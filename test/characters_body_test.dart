import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rick_and_morty/business_logic/cubit/character_cubit.dart';
import 'package:rick_and_morty/presentation/widgets/characters_body.dart';

import 'fake_repository.dart';

void main() {
  testWidgets('the error screen offers a retry', (tester) async {
    final repository = FakeRepository()..fail = true;
    await tester.pumpWidget(MaterialApp(
      home: BlocProvider(
        create: (_) => CharactersCubit(repository)..loadFirstPage(),
        child: const Scaffold(body: CharactersBody()),
      ),
    ));
    await tester.pump();

    await tester.ensureVisible(find.text('Retry'));
    await tester.tap(find.text('Retry'));
    await tester.pump();

    expect(repository.requests, ['1:', '1:']);
  });
}
