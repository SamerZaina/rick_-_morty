// In this class we will add the route of all screens we have
import 'package:breaking_series/constant/strings.dart';
import 'package:breaking_series/presentation/screens/characters_screen.dart';
import 'package:flutter/material.dart' ;
class AppRouter{
  Route? generateRouter(RouteSettings settings ){
      switch(settings.name){
        // we write charactersScreen from constant class instead of "/" , so more clear and understandable .  
        case charactersScreen :
            return MaterialPageRoute(builder: (_) => CharactersScreen() );

        case characterDetails :
          return MaterialPageRoute(builder: (_) => CharactersScreen() );
      }
  }
}