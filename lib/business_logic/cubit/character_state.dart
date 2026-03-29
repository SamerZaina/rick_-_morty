part of 'character_cubit.dart';

// In this class we specify the states that we have in the projects
// for example , when it's loaded this is state
// every state in this class must extends thr CharacterState class


// this abstract class that have one job -> tell you which class is state class
@immutable
abstract class CharactersState {}

class CharactersInitial extends CharactersState {}


//This class after loaded the charaters , so that mean we should have list of Characters
class CharacterLoaded extends CharactersState {
  final List<Character> characters ;

  CharacterLoaded(this.characters);
}

class CharactersError extends CharactersState {
  final String message;

  CharactersError(this.message);
}


