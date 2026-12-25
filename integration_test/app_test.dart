import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:rick_and_morty/app_router.dart';
import 'package:rick_and_morty/business_logic/cubit/character_cubit.dart';
import 'package:rick_and_morty/main.dart';
import 'package:rick_and_morty/presentation/screens/characters_details.dart';
import 'package:rick_and_morty/presentation/widgets/character_item.dart';
import 'package:rick_and_morty/presentation/widgets/characters_body.dart';

/// Runs the real app against the real API.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  // pumpAndSettle would never return while a spinner or a GIF is animating.
  Future<void> waitFor(WidgetTester tester, bool Function() done,
      String what) async {
    for (var i = 0; i < 150; i++) {
      await tester.pump(const Duration(milliseconds: 200));
      if (done()) return;
    }
    fail('Timed out waiting for $what');
  }

  testWidgets('list, paging, search and details', (tester) async {
    await tester.pumpWidget(RickAndMortyApp(router: AppRouter()));

    CharactersState state() => tester
        .element(find.byType(CharactersBody))
        .read<CharactersCubit>()
        .state;
    List<String> names() => switch (state()) {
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
