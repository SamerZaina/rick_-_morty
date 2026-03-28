import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'character_state.dart';

class CharactersCubit extends Cubit<CharactersState> {
  CharactersCubit() : super(CharactersInitial());
}
