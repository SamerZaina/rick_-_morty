import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'business_logic/cubit/character_cubit.dart';
import 'constant/strings.dart';
import 'data/api_services/character_api_service.dart';
import 'data/models/character.dart';
import 'data/repository/characters_repository.dart';
import 'presentation/screens/characters_details.dart';
import 'presentation/screens/characters_screen.dart';

class AppRouter {
  AppRouter({CharactersRepository? repository})
      : _repository =
            repository ?? CharactersRepository(CharactersApiService());

  final CharactersRepository _repository;

  Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case charactersRoute:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => CharactersCubit(_repository)..loadFirstPage(),
            child: const CharactersScreen(),
          ),
        );
      case characterDetailsRoute:
        final character = settings.arguments! as Character;
        return MaterialPageRoute(
          builder: (_) => CharactersDetails(character: character),
        );
    }
    return null;
  }
}
