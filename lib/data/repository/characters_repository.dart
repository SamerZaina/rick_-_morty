import '../api_services/character_api_service.dart';
import '../models/character.dart';

class CharactersRepository {
  CharactersRepository(this._apiService);

  final CharactersApiService _apiService;

  Future<CharacterPage> getCharacters(int page, {String name = ''}) =>
      _apiService.fetchCharacters(page, name: name);
}
