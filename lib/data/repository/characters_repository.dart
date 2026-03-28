import 'package:breaking_series/data/api_services/character_api_services.dart';
import 'package:breaking_series/data/models/characters.dart';

// In this class we store the response that give all charters

class CharactersRepository {
  // we make an instance object from the charactersApiServices to pass from
  // api -> repository (later to UI ) as we follow clean Arch .
  final CharactersApiServices charactersApiServices ;

  CharactersRepository(this.charactersApiServices);

  // This method for getAllCharacter , and make map between every char and it's
  // information , and return list of character ( ready to display in UI )
  Future<List<dynamic>> getAllCharacters() async {
    final character = await CharactersApiServices().getAllCharacters() ;

    return character.map((character) => Characters.fromJson(character)).toList();
  }
}