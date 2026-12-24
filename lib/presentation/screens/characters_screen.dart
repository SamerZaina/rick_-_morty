import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_offline/flutter_offline.dart';

import '../../business_logic/cubit/character_cubit.dart';
import '../../constant/project_colors.dart';
import '../widgets/characters_body.dart';
import '../widgets/status_message.dart';

class CharactersScreen extends StatefulWidget {
  const CharactersScreen({super.key});

  @override
  State<CharactersScreen> createState() => _CharactersScreenState();
}

class _CharactersScreenState extends State<CharactersScreen> {
  final _searchController = TextEditingController();
  Timer? _debounce;
  bool _isSearching = false;

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onQueryChanged(String query) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      context.read<CharactersCubit>().search(query);
    });
  }

  void _startSearch() {
    // Lets the system back button close the search first.
    ModalRoute.of(context)!
        .addLocalHistoryEntry(LocalHistoryEntry(onRemove: _stopSearch));
    setState(() => _isSearching = true);
  }

  void _stopSearch() {
    _debounce?.cancel();
    _searchController.clear();
    if (!mounted) return;
    context.read<CharactersCubit>().search('');
    setState(() => _isSearching = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ProjectColor.secondColor,
      appBar: AppBar(
        backgroundColor: ProjectColor.baseColor,
        leading: _isSearching
            ? const BackButton(color: ProjectColor.thirdColor)
            : null,
        title: _isSearching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                cursorColor: ProjectColor.thirdColor,
                style: const TextStyle(
                    color: ProjectColor.fourthColor, fontSize: 18),
                decoration: const InputDecoration(
                  hintText: 'Find a character ...',
                  hintStyle: TextStyle(color: ProjectColor.fourthColor),
                  border: InputBorder.none,
                ),
                onChanged: _onQueryChanged,
              )
            : const Text(
                'Characters',
                style: TextStyle(
                  color: ProjectColor.fourthColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
        actions: [
          IconButton(
            icon: Icon(
              _isSearching ? Icons.clear : Icons.search,
              color: ProjectColor.thirdColor,
            ),
            onPressed: _isSearching
                ? () => Navigator.pop(context)
                : _startSearch,
          ),
        ],
      ),
      body: OfflineBuilder(
        connectivityBuilder: (context, connectivity, child) {
          if (connectivity.contains(ConnectivityResult.none)) {
            return const StatusMessage(
              asset: 'assets/images/noInternet.png',
              title: 'No Connection',
              subtitle: 'Check your internet connection',
            );
          }
          return child;
        },
        child: const CharactersBody(),
      ),
    );
  }
}
