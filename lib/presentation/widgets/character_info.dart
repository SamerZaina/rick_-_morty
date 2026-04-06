import 'package:flutter/material.dart';

import '../../constant/project_colors.dart';

Widget characterInfo(String title , String value){
  // RichText is a text with high control of it
  return RichText(
    maxLines: 1,
    overflow: TextOverflow.ellipsis, // add ... if the text is bigger that it's space
    text: TextSpan(
      children: [
        TextSpan(
            text: title,
            style: TextStyle(
                color: ProjectColor.thirdColor,
                fontWeight: FontWeight.bold,
                fontSize: 18
            )
        ),

        TextSpan(
            text: value,
            style: TextStyle(
                color: ProjectColor.fourthColor,
                fontSize: 18
            )
        )
      ],
    ),

  );
}