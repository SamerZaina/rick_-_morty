import 'package:breaking_series/business_logic/cubit/character_cubit.dart';
import 'package:breaking_series/constant/project_colors.dart';
import 'package:breaking_series/data/models/character.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../widgets/character_item.dart';
class CharactersScreen extends StatefulWidget {
  const CharactersScreen({super.key});

  @override
  State<CharactersScreen> createState() => _CharactersScreenState();
}

class _CharactersScreenState extends State<CharactersScreen> {
  late List<Character> allCharacter;
  late List<Character> searchForCharacter  ;
  // this is tell the status right now ,are searching now or not ?
  bool isSearch = false ;
  // this controller for search
  final _searchTextController = TextEditingController();

  Widget _searchBuilderField(){
    return TextField(
      controller: _searchTextController,
      cursorColor: ProjectColor.thirdColor,
      decoration: InputDecoration(
        hintText: "Find a character ...",
        helperStyle: TextStyle(
          color: ProjectColor.fourthColor,
          fontSize: 18
        ),
      ),

      // here we specify the character that you search about
      onChanged: (searchedCharacter){
        /// TODO later we stop here

        addSearchedForItemsToSearchedList(searchedCharacter);
      },
    );
  }
  void addSearchedForItemsToSearchedList(String searchedCharacter){

  }



  @override
   void initState()  {
    // TODO: implement initState
    super.initState();
    // We need the BlocProvider that the current context known it
    // which it's child of it , so it know it as we talk before .
    // we just trigger loading
    Future.microtask(() {
      context.read<CharactersCubit>().getAllCharacter();
    });
  }

  @override
  Widget build(BuildContext context) {

      return  Scaffold(
      appBar: AppBar(
      backgroundColor: ProjectColor.baseColor,
        title: Text(
          'Characters',
          style: TextStyle(
            color: ProjectColor.fourthColor,
            fontWeight: FontWeight.bold,

          ),
        ),
      ),
        // here after above provide the cubit , we build the bloc
        // at the accurate place that affected of the bloc
        body: BlocBuilder<CharactersCubit,CharactersState>(
            builder: (context, state){
              print("state $state");
              // we make desions depends on the states we made in
              // Cubit state class
              if(state is CharacterLoaded){
                // allCharacters in init so every part of project is know it
                // we give it the value of List (state).characters ,which the
                // state has it as we learn before .
                final allCharacters = (state).characters ;
                if (allCharacters.isEmpty) {
                  return Center(
                    child: Text("No Characters Found"),
                  );
                }
                return SingleChildScrollView(
                  child: Container(
                    color: ProjectColor.secondColor,
                    child: Column(
                      children: [
                        GridView.builder(
                          itemCount: allCharacters.length,
                          shrinkWrap: true,
                          physics: const ClampingScrollPhysics(),
                          padding: EdgeInsets.zero,
                          itemBuilder: (context , index){
                            return CharacterItem(character: allCharacters[index],);
                          },
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                              childAspectRatio: 0.70,
                              crossAxisSpacing: 1,
                              mainAxisSpacing: 1
                            ))
                      ],
                    ),
                  ),
                );

              }else if(state is CharactersError){
                return Center(
                  child:Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('assets/images/noInternet.png',) ,
                      Text("No Connection" ,
                        style: TextStyle(
                            fontSize: 24,
                            color: ProjectColor.baseColor
                        ),),
                      Text("Check your internet connections" ,
                      style: TextStyle(
                        fontSize: 18,
                        color: ProjectColor.baseColor
                      ),)
                    ],
                  ),
                );
              }

              else{
                return Center(
                  child: CircularProgressIndicator(
                    color: ProjectColor.secondColor,
                  ),
                );
              }

            }
            ),

    );
  }
}
