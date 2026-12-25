import 'package:flutter_test/flutter_test.dart';
import 'package:rick_and_morty/business_logic/cubit/character_cubit.dart';

import 'fake_repository.dart';

void main() {
  late FakeRepository repository;
  late CharactersCubit cubit;

  setUp(() {
    repository = FakeRepository();
    cubit = CharactersCubit(repository);
  });
  tearDown(() => cubit.close());

  CharactersLoaded loaded() => cubit.state as CharactersLoaded;

  test('appends pages until there are no more', () async {
    await cubit.loadFirstPage();
    await cubit.loadNextPage();
    await cubit.loadNextPage();

    expect(loaded().characters.map((c) => c.id), [1, 2]);
    expect(loaded().hasMore, isFalse);
    expect(repository.requests, ['1:', '2:']);
  });

  test('reports a failure instead of an empty list', () async {
    repository.fail = true;
    await cubit.loadFirstPage();

    expect(cubit.state, isA<CharactersError>());
  });

  test('keeps loaded characters when the next page fails', () async {
    await cubit.loadFirstPage();
    repository.fail = true;
    await cubit.loadNextPage();

    expect(loaded().characters, hasLength(1));
    expect(loaded().loadMoreFailed, isTrue);
  });

  test('searches from the first page', () async {
    await cubit.search('  nobody ');

    expect(loaded().characters, isEmpty);
    expect(repository.requests, ['1:nobody']);
  });
}
