import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../business_logic/cubit/character_cubit.dart';
import '../../constant/project_colors.dart';
import 'character_item.dart';
import 'status_message.dart';

/// The grid of characters and its loading, empty and error states.
class CharactersBody extends StatelessWidget {
  const CharactersBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CharactersCubit, CharactersState>(
      builder: (context, state) => switch (state) {
        CharactersInitial() || CharactersLoading() => const Center(
            child: CircularProgressIndicator(color: ProjectColor.thirdColor),
          ),
        CharactersError(:final message) => StatusMessage(
            asset: 'assets/images/noInternet.png',
            title: 'Something went wrong',
            subtitle: message,
            onRetry: context.read<CharactersCubit>().loadFirstPage,
          ),
        CharactersLoaded(characters: []) => const StatusMessage(
            asset: 'assets/images/noCharacterFounded.gif',
            title: 'No characters found',
          ),
        final CharactersLoaded loaded => _grid(context, loaded),
      },
    );
  }

  Widget _grid(BuildContext context, CharactersLoaded state) {
    final cubit = context.read<CharactersCubit>();
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        // After a failure, wait for the user to press the button.
        if (notification.metrics.extentAfter < 400 && !state.loadMoreFailed) {
          cubit.loadNextPage();
        }
        return false;
      },
      child: CustomScrollView(
        slivers: [
          SliverGrid.builder(
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 240,
              childAspectRatio: 0.70,
              crossAxisSpacing: 1,
              mainAxisSpacing: 1,
            ),
            itemCount: state.characters.length,
            itemBuilder: (_, index) =>
                CharacterItem(character: state.characters[index]),
          ),
          if (state.hasMore)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Center(
                  child: state.isLoadingMore
                      ? const CircularProgressIndicator(
                          color: ProjectColor.thirdColor)
                      : ElevatedButton(
                          onPressed: cubit.loadNextPage,
                          child: Text(state.loadMoreFailed
                              ? 'Retry'
                              : 'Load more'),
                        ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
