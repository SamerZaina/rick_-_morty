import 'package:flutter/material.dart';
import '../../constant/project_colors.dart';
import '../../data/models/character.dart';




Widget buildSilverAppBar({required Character character}){
  return SliverAppBar(
    leading: BackButton(
      color: ProjectColor.thirdColor,

    ),
    expandedHeight: 550,
    pinned: true,
    stretch: true,
    backgroundColor: ProjectColor.secondColor,
    flexibleSpace: FlexibleSpaceBar(
      centerTitle: true,
      title: Text(
        character.name,
        style: TextStyle(
            color: ProjectColor.secondColor,
            backgroundColor:
            ProjectColor.fourthColor.withValues(alpha: 0.75)

        ),
        textAlign: TextAlign.start,
      ),
      // we put the background through Hero to implement the animation to the image
      background: Hero(
          tag: character.id,
          child:Image.network(
            character.image ,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) =>
                Image.asset('assets/images/userNotFound.png'),
          )
      ),
    ),
  );
}