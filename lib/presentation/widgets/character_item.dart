import 'package:breaking_series/constant/project_colors.dart';
import 'package:breaking_series/data/models/character.dart';
import 'package:flutter/material.dart';

import '../../constant/strings.dart';

class CharacterItem extends StatelessWidget {
  final Character character ;

  const CharacterItem({Key? key , required this.character}) : super(key: key);



  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsetsDirectional.fromSTEB(8, 8, 8, 8),
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: ProjectColor.fourthColor,
        borderRadius: BorderRadius.circular(8),

      ),

      // we put onTap feature to the GridTile , to go to detailed screen
      child: InkWell(
        // when click -> push characterDetails screen and also pass the argument character
        onTap: ()=> Navigator.pushNamed(context, characterDetails
            , arguments: character),
        // Hero is widget used when you add animation when navigate from screen
        // to another screen , depends on tag (unique ID )
        child: Hero(
          
          tag: character.id!,
          child: GridTile(
              child: Container(
                color: ProjectColor.thirdColor,
                child: (character.image != null && character.image!.isNotEmpty) ?
                    FadeInImage.assetNetwork(
                      width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.contain,
                        placeholder: 'assets/images/loading.gif',
                        image: character.image!
                    ) :
                    Image.asset("assets/images/userNotFound.png")

          ),


            footer: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                  horizontal: 15,
              vertical: 10),
              //Note : Flutter stop withOpacity(double value between 0.0 -> 1.0)
              // Instead , it use withValues(alpha: 0.2 , red ,green , blue) , which
              // provide more control to the color (alpha is like opacity )
              color: ProjectColor.baseColor.withValues(alpha: 0.2),
              alignment: Alignment.bottomCenter,
              child: Text('${character.name ?? 'UNKNOWN'}'
                ,style:TextStyle(fontSize: 16 ,
                color: ProjectColor.secondColor
                ) ,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
                textAlign: TextAlign.center,

              ),

            ),
          ),
        ),
      ),
    );
  }
}
