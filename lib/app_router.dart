// In this class we will add the route of all screens we have
import 'package:breaking_series/business_logic/cubit/character_cubit.dart';
import 'package:breaking_series/constant/strings.dart';
import 'package:breaking_series/data/api_services/character_api_services.dart';
import 'package:breaking_series/data/repository/characters_repository.dart';
import 'package:breaking_series/presentation/screens/characters_details.dart';
import 'package:breaking_series/presentation/screens/characters_screen.dart';
import 'package:flutter/material.dart' ;
import 'package:flutter_bloc/flutter_bloc.dart';

import 'data/models/character.dart';
class AppRouter{

  // we make two instance of Repo & Cubit as we need them later 
  late CharactersRepository charactersRepository ;
  late CharactersCubit charactersCubit ;


  //This constructor we initialize values to both Repo & Cubit instance
  AppRouter(){
    charactersRepository = CharactersRepository(CharactersApiServices());
    charactersCubit = CharactersCubit(charactersRepository) ;
  }
  

  Route? generateRouter(RouteSettings settings ){
      switch(settings.name){
        // we write charactersScreen from constant class instead of "/" , so more clear and understandable .  
        case charactersScreen :
            // here we make above the CharacterScreen BlocProvider(we built it)
            return MaterialPageRoute(builder: (_) => BlocProvider(
                // it will provide the Cubit to the UI which it's deal with it
                // as follow the flow of the data .
                create: (BuildContext) => charactersCubit,
              // the child of the provider is the UI Screen .
              child: CharactersScreen(),
            ),



            );

        case characterDetails :
          // this line code for pass the argument to the characterDetails screen
          final selectedCharacter = settings.arguments as Character ;
          return MaterialPageRoute(builder: (_) =>
              CharactersDetails(character: selectedCharacter) );
      }
  }
}