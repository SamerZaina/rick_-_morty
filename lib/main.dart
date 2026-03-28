import 'package:breaking_series/app_router.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(RockMorty(appRouter:AppRouter()));
}

class RockMorty extends StatelessWidget {

  // reference from AppRouter class to put it in onGenerateRoute
  // (which need Function(RouterSetting))
  final AppRouter appRouter ;
  const RockMorty({Key? key , required this.appRouter}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rock & Morty ',
      debugShowCheckedModeBanner: false,
      // it will display the screen with the specific router
      // (which generateRouter function tell it to do )
      onGenerateRoute:appRouter.generateRouter ,

    );
  }
}

