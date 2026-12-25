import 'package:flutter/material.dart';

import 'app_router.dart';

void main() {
  runApp(RickAndMortyApp(router: AppRouter()));
}

class RickAndMortyApp extends StatelessWidget {
  const RickAndMortyApp({super.key, required this.router});

  final AppRouter router;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rick & Morty',
      debugShowCheckedModeBanner: false,
      onGenerateRoute: router.generateRoute,
    );
  }
}
