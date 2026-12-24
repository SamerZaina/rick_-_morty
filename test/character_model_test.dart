import 'package:flutter_test/flutter_test.dart';
import 'package:rick_and_morty/data/models/character.dart';

void main() {
  test('parses a page whose "prev" link is a string', () {
    final page = CharacterPage.fromJson({
      'info': {'next': 'page=3', 'prev': 'page=1'},
      'results': [
        {
          'id': 21,
          'name': 'Aqua Morty',
          'origin': {'name': 'unknown'},
          'location': {'name': 'Citadel of Ricks'},
        },
      ],
    });

    expect(page.hasMore, isTrue);
    expect(page.characters.single.locationName, 'Citadel of Ricks');
    expect(page.characters.single.type, '');
  });

  test('knows when it is the last page', () {
    final page = CharacterPage.fromJson({
      'info': {'next': null},
      'results': <dynamic>[],
    });

    expect(page.hasMore, isFalse);
  });
}
