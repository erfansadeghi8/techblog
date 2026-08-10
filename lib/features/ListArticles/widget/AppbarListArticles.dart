import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppbarListArticles extends StatelessWidget {
  const AppbarListArticles({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            color: Color.fromARGB(255, 151, 120, 175),
          ),
          child: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(
              CupertinoIcons.arrow_right,
              color: Colors.white,
              size: 25,
            ),
          ),
        ),
        Text(
          "لیست مقاله ها",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontFamily: "dana",
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
