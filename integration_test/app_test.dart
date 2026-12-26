import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:rick_and_morty/app_router.dart';
import 'package:rick_and_morty/business_logic/cubit/character_cubit.dart';
import 'package:rick_and_morty/constant/strings.dart';
import 'package:rick_and_morty/data/api_services/character_api_service.dart';
import 'package:rick_and_morty/data/repository/characters_repository.dart';
import 'package:rick_and_morty/main.dart';
import 'package:rick_and_morty/presentation/screens/characters_details.dart';
import 'package:rick_and_morty/presentation/widgets/character_item.dart';
import 'package:rick_and_morty/presentation/widgets/characters_body.dart';

/// Answers like the real API, so the test does not depend on the network.
/// Two pages of 20, filtering by name, and 404 when nothing matches.
class FakeApi implements HttpClientAdapter {
  final requests = <String>[];

  static final _all = [
    for (var id = 1; id <= 40; id++)
      {
        'id': id,
        'name': switch (id) {
          1 => 'Rick Sanchez',
          2 => 'Morty Smith',
          3 => 'Summer Smith',
          _ => 'Character $id',
        },
      },
  ];

  @override
  Future<ResponseBody> fetch(RequestOptions options,
      Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    final page = options.queryParameters['page'] as int;
    final name = options.queryParameters['name'] as String? ?? '';
    requests.add('$page:$name');

    final found = _all
        .where((c) => '${c['name']}'.toLowerCase().contains(name.toLowerCase()))
        .toList();
    final results = found.skip((page - 1) * 20).take(20).toList();
    return ResponseBody.fromString(
      jsonEncode(results.isEmpty
          ? {'error': 'There is nothing here'}
          : {
              'info': {'next': found.length > page * 20 ? 'next' : null},
              'results': results,
            }),
      results.isEmpty ? 404 : 200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

/// Runs the real app on a device. Only the HTTP layer is faked.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  final api = FakeApi();

  // pumpAndSettle would never return while a spinner or a GIF is animating.
  Future<void> waitFor(WidgetTester tester, bool Function() done,
      String what) async {
    for (var i = 0; i < 150; i++) {
      await tester.pump(const Duration(milliseconds: 200));
      if (done()) return;
    }
    final body = find.byType(CharactersBody);
    final state = body.evaluate().isEmpty
        ? 'no list on screen'
        : '${tester.element(body).read<CharactersCubit>().state}';
    fail('Timed out waiting for $what. State: $state. '
        'Requests: ${api.requests}');
  }

  testWidgets('list, paging, search and details', (tester) async {
    final dio = Dio(BaseOptions(baseUrl: baseUrl))..httpClientAdapter = api;
    await tester.pumpWidget(RickAndMortyApp(
      router: AppRouter(
        repository: CharactersRepository(CharactersApiService(dio)),
      ),
    ));

    CharactersState state() => tester
        .element(find.byType(CharactersBody))
        .read<CharactersCubit>()
        .state;
    List<String> names() => find.byType(CharactersBody).evaluate().isEmpty ? const [] : switch (state()) {
          CharactersLoaded(:final characters) =>
            characters.map((c) => c.name).toList(),
          _ => const [],
        };

    await waitFor(tester, () => names().isNotEmpty, 'the first page');
    expect(names().first, 'Rick Sanchez');
    final firstPage = names().length;

    for (var i = 0; i < 15 && names().length == firstPage; i++) {
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -600));
      await tester.pump(const Duration(seconds: 1));
    }
    await waitFor(tester, () => names().length > firstPage, 'the second page');

    await tester.tap(find.byIcon(Icons.search));
    await tester.pump(const Duration(seconds: 1));
    await tester.enterText(find.byType(TextField), 'Summer');
    await waitFor(
        tester,
        () => names().isNotEmpty && names().every((n) => n.contains('Summer')),
        'search results');

    await tester.enterText(find.byType(TextField), 'zzzzqqqq');
    await waitFor(tester,
        () => find.text('No characters found').evaluate().isNotEmpty,
        'the empty state');

    await tester.tap(find.byIcon(Icons.clear));
    await waitFor(
        tester,
        () => names().isNotEmpty && names().first == 'Rick Sanchez',
        'the full list to return');

    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.byType(CharacterItem).first);
    await waitFor(tester,
        () => find.byType(CharactersDetails).evaluate().isNotEmpty,
        'the details screen');
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.byType(BackButton));
    await waitFor(tester,
        () => find.byType(CharactersDetails).evaluate().isEmpty,
        'the list again');
  });
}
