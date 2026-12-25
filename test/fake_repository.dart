import 'package:rick_and_morty/data/models/character.dart';
import 'package:rick_and_morty/data/repository/characters_repository.dart';

/// Returns scripted answers instead of calling the network.
class FakeRepository implements CharactersRepository {
  bool fail = false;
  final requests = <String>[];

  @override
  Future<CharacterPage> getCharacters(int page, {String name = ''}) async {
    requests.add('$page:$name');
    if (fail) throw Exception('offline');
    if (name == 'nobody') return CharacterPage.empty;
    return CharacterPage(
      characters: [Character(id: page, name: 'Rick $page')],
      hasMore: page < 2,
    );
  }
}
