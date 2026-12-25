part of 'character_cubit.dart';

@immutable
sealed class CharactersState {
  const CharactersState();
}

final class CharactersInitial extends CharactersState {
  const CharactersInitial();
}

final class CharactersLoading extends CharactersState {
  const CharactersLoading();
}

final class CharactersLoaded extends CharactersState {
  const CharactersLoaded(
    this.characters, {
    required this.hasMore,
    this.isLoadingMore = false,
    this.loadMoreFailed = false,
  });

  final List<Character> characters;
  final bool hasMore;
  final bool isLoadingMore;
  final bool loadMoreFailed;
}

final class CharactersError extends CharactersState {
  const CharactersError(this.message);

  final String message;
}
