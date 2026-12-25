import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/character.dart';
import '../../data/repository/characters_repository.dart';

part 'character_state.dart';

class CharactersCubit extends Cubit<CharactersState> {
  CharactersCubit(this._repository) : super(const CharactersInitial());

  final CharactersRepository _repository;

  String _query = '';
  int _nextPage = 1;

  /// Grows with every new list, so late responses for an old one are ignored.
  int _generation = 0;

  Future<void> search(String query) async {
    final trimmed = query.trim();
    if (trimmed == _query) return;
    _query = trimmed;
    await loadFirstPage();
  }

  Future<void> loadFirstPage() async {
    final generation = ++_generation;
    emit(const CharactersLoading());
    try {
      final page = await _repository.getCharacters(1, name: _query);
      if (isClosed || generation != _generation) return;
      _nextPage = 2;
      emit(CharactersLoaded(page.characters, hasMore: page.hasMore));
    } catch (error, stackTrace) {
      if (isClosed || generation != _generation) return;
      addError(error, stackTrace);
      emit(const CharactersError('Check your internet connection'));
    }
  }

  Future<void> loadNextPage() async {
    final current = state;
    if (current is! CharactersLoaded ||
        !current.hasMore ||
        current.isLoadingMore) {
      return;
    }
    final generation = _generation;
    emit(CharactersLoaded(current.characters,
        hasMore: true, isLoadingMore: true));
    try {
      final page = await _repository.getCharacters(_nextPage, name: _query);
      if (isClosed || generation != _generation) return;
      _nextPage++;
      emit(CharactersLoaded(
        [...current.characters, ...page.characters],
        hasMore: page.hasMore,
      ));
    } catch (error, stackTrace) {
      if (isClosed || generation != _generation) return;
      addError(error, stackTrace);
      emit(CharactersLoaded(current.characters,
          hasMore: true, loadMoreFailed: true));
    }
  }
}
