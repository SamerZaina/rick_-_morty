import 'package:breaking_series/constant/project_colors.dart';
import 'package:breaking_series/presentation/widgets/character_info.dart';
import 'package:flutter/material.dart';

import '../../data/models/character.dart';
import '../widgets/build_Silver_App.dart';
class CharactersDetails extends StatelessWidget {

  final Character character ;
  // the selected character is required in this screen , don't enter
  // it without the character
  const CharactersDetails({super.key, required  this.character});


  Widget buildDivider(double endIndent){
    return Divider(
      color: ProjectColor.thirdColor,
      height: 30,
      endIndent:endIndent ,
      thickness: 2,
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ProjectColor.baseColor,
      body: CustomScrollView(
        slivers: [
          // is the above component of the CustomScrollView (in our project is the image)
          buildSilverAppBar(character:character) ,
          // is the below component of the CustomScrollView
          SliverList(
              delegate: SliverChildListDelegate(
                // the item we added below 
                [
                 Container(
                   margin: EdgeInsets.fromLTRB(14, 14, 14, 0),
                  padding: EdgeInsets.all(8),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [


                      characterInfo("ID: ", "${character.id}"),
                      buildDivider(350),
                      characterInfo("Species: ", "${character.species}"),
                      buildDivider(300),
                      characterInfo("Status: ", "${character.status}"),
                      buildDivider(310),
                      characterInfo("Location: ", "${character.location?.name}"),
                      buildDivider(290),
                      characterInfo("Origin: ", "${character.origin?.name}"),
                      buildDivider(315),
                      characterInfo("Gender: ", "${character.gender}"),
                      buildDivider(305),
                      characterInfo("Type: ", character.type!.isEmpty ? "No type" : "${character.type}"),
                      buildDivider(325),
                      characterInfo("Created: ", "${character.created}".substring(0,9)),
                      buildDivider(300),



                    ],
                  ),
                 )

                ]
              ),
          ),
        ],
      )
    );
  }
}
