import 'package:bloc/bloc.dart';
import 'package:breaking_series/data/repository/characters_repository.dart';
import 'package:meta/meta.dart';

import '../../data/models/character.dart';

part 'character_state.dart';

class CharactersCubit extends Cubit<CharactersState> {

  // The Cubit will deal with repository , so we need instance of the repo to get the
  // data we needed .
  final CharactersRepository charactersRepository ;
  late List<Character> characters;

  CharactersCubit(this.charactersRepository) : super(CharactersInitial());

  // Why it's not Future ?
  // because the data store in repository , we will not wait ti fetch them
  void getAllCharacter(){
    // We need to get all characters from the repo
    // then we need -> start the state that related to load all charaters
    // as we know before , this state after get all characters , that exactly
    // what we do below , we get all char then start it (emit like we start it )
    charactersRepository.getAllCharacters().then((characters){
      if(characters.isEmpty){
        emit(CharactersError("Error")); // emit which start the state emit(state)
      }else{
        emit(CharacterLoaded(characters));
      }
      this.characters = characters ;
    }).catchError((erorr){
      emit(CharactersError("Connection error"));
      print("Cubit Error : $erorr");
    });

  }


}

