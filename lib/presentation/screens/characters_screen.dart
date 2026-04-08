import 'package:breaking_series/business_logic/cubit/character_cubit.dart';
import 'package:breaking_series/constant/project_colors.dart';
import 'package:breaking_series/data/models/character.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_offline/flutter_offline.dart';

import '../widgets/character_item.dart';
class CharactersScreen extends StatefulWidget {
  const CharactersScreen({super.key});

  @override
  State<CharactersScreen> createState() => _CharactersScreenState();
}

class _CharactersScreenState extends State<CharactersScreen> {
  late List<Character> allCharacters;
   List<Character> _searchForCharacter = [] ;
  // this is tell the status right now ,are searching now or not ?
  bool _isSearch = false ;
  // this controller for search
  final _searchTextController = TextEditingController();

  Widget _buildSearchField(){
    return TextField(
      controller: _searchTextController,
      cursorColor: ProjectColor.thirdColor,
      style: TextStyle(
        color: ProjectColor.fourthColor,
        fontSize: 18
      ),
      decoration: InputDecoration(
        hintText: "Find a character ...",
        border: InputBorder.none,
        hintStyle: TextStyle(
          fontSize: 18,
          color: ProjectColor.fourthColor
        ),
        helperStyle: TextStyle(
          color: ProjectColor.thirdColor,
          fontSize: 18
        ),

      ),

      // here we specify the character that you search about
      // when you change any thing in the textField ( like you write/delete any
      // character ), so it will react toward that .
      onChanged: (searchedCharacter){
        addSearchedForItemsToSearchedList(searchedCharacter);

      },
    );
  }

  Widget buildBlocWidget(){
   return  BlocBuilder<CharactersCubit,CharactersState>(
       builder: (context, state){
         print("state $state");
         // we make desions depends on the states we made in
         // Cubit state class
         if(state is CharacterLoaded){
           // allCharacters in init so every part of project is know it
           // we give it the value of List (state).characters ,which the
           // state has it as we learn before .
           allCharacters = (state).characters ;
           // we give the allCharacters which initilize in the class above
           // to the allCharacters given by the state of the Cubit
           // we do that in the aim of using it in the search for some char
           //this.allCharacter = allCharacters;
           if (allCharacters.isEmpty) {
             return Center(
               child: Text("No Characters Found"),
             );
           }
           if(_isSearch && _searchForCharacter.isEmpty){
             return Center(
               child: Column(
                 mainAxisAlignment: MainAxisAlignment.center,
                 children: [
                   Image.asset("assets/images/noCharacterFounded.gif"),
                   Text("No Characters Founded" ,
                     style: TextStyle(
                         color: ProjectColor.fourthColor
                     ),)
                 ],
               ),
             );
           }else{
             return SingleChildScrollView(
               child: Container(
                 color: ProjectColor.secondColor,
                 child: Column(
                   children: [
                     GridView.builder(
                         itemCount: _searchTextController.text.isEmpty ? allCharacters.length
                             : _searchForCharacter.length,
                         shrinkWrap: true,
                         physics: const ClampingScrollPhysics(),
                         padding: EdgeInsets.zero,
                         itemBuilder: (context , index){

                           return CharacterItem(
                             character: _searchTextController.text.isEmpty
                                 ? allCharacters[index]
                                 : _searchForCharacter[index],
                           );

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
           }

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
   );
  }

  //
  void addSearchedForItemsToSearchedList(String searchedCharacter){

    // searchForCharacter -> return all character that the user search for it
    // that by filter the character depends on the character that the user
    // search for it (the input in search field)
    //  allCharacter.where -> find from this list (iterate char by char), where
    // the char (to lowercase to flexible with user input) start with the char
    // that the user input .
      _searchForCharacter = allCharacters.where(
              (character) => character.name!.
              toLowerCase().startsWith(searchedCharacter)).toList();
      setState(() {
        _isSearch = true ;
      });
  }

  List<Widget> _buildAppBarActions() {

    if(_isSearch){
      return [
        IconButton(onPressed: (){
          _clearSearch() ;
          // as we said in the _startSearch , we build new context (navigate  to
          // new one , when we start search ) , so below we pop the current widget
          // so the back button will disappear , and the original bar will returned
          Navigator.pop(context);
        }, icon: Icon(
          Icons.clear,
          color: ProjectColor.thirdColor,
        ))
      ];
    }else{
      return [
        IconButton(onPressed: _startSearch,
            icon: Icon(
          Icons.search,
          color: ProjectColor.thirdColor,
        ))
      ];
    }
  }

  // when you press on search button ,it create backbutton (it seem like i enter
  // to new widget context)
  void _startSearch(){
    if(!_isSearch){
      ModalRoute.of(context)!.addLocalHistoryEntry(
          LocalHistoryEntry(
              onRemove: _stopSearch
          )
      ) ;
    }
    setState(() {
      _isSearch = true;
    });
  }

  void _stopSearch(){
    _clearSearch();

    setState(() {
      _isSearch = false ;
    });
  }

  // This method for clear the data in the search ,depends on the controller
  void _clearSearch(){
    setState(() {
      _searchTextController.clear();
    });
  }

  Widget _buildAppBarTitle(){
    return  Text(
      'Characters',
      style: TextStyle(
        color: ProjectColor.fourthColor,
        fontWeight: FontWeight.bold,

      ),
    );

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

      return    Scaffold(
        backgroundColor: ProjectColor.secondColor,
        appBar: AppBar(
            leading: _isSearch ? BackButton(color:ProjectColor.thirdColor) : null,
            backgroundColor: ProjectColor.baseColor,
            // the two shapes of the app bar title that expected
            title: _isSearch ? _buildSearchField() : _buildAppBarTitle(),
            actions: _buildAppBarActions()
        ),
        // here after above provide the cubit , we build the bloc
        // at the accurate place that affected of the bloc
        body: OfflineBuilder(
          child:  Center(
            child: Text("data"),
          ),
          
          connectivityBuilder: (
              BuildContext context,
              List<ConnectivityResult> connectivity,
              Widget child,
              ) {
            final bool connected = !connectivity.contains(ConnectivityResult.none);
            if(connected){
              return buildBlocWidget() ;
            }else {
              return Center(
                child:Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/images/noInternet.png',) ,
                    Text("No Connection" ,
                      style: TextStyle(
                          fontSize: 24,
                          color: ProjectColor.fourthColor
                      ),),
                    Text("Check your internet connections" ,
                      style: TextStyle(
                          fontSize: 18,
                          color: ProjectColor.fourthColor
                      ),)
                  ],
                ),
              );
            }
          }
        )


      );
  }


}


