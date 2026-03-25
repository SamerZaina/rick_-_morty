import 'package:breaking_series/app_router.dart';
import 'package:flutter/material.dart';

void main() {
  runApp( BreakingBad(appRouter:AppRouter() , ));
}

class BreakingBad extends StatelessWidget {

  // reference from AppRouter class to put it in onGenerateRoute (which need Function(RouterSetting))
  final AppRouter appRouter ;
  const BreakingBad({Key? key , required this.appRouter}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Breaking Bad',
      debugShowCheckedModeBanner: false,
      // it will display the screen with the specific router (which generateRouter function tell it to do )
      onGenerateRoute:appRouter.generateRouter ,

    );
  }
}

