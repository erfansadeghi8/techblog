import 'package:flutter/material.dart';
import 'package:techblog/core/utils/image_helper.dart';
import 'package:techblog/model/model.dart';

class InfromationUser extends StatelessWidget {
  final padcastListModel post;
  const InfromationUser({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 10, 20, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(
            width: 40,
            height: 40,
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: post.imageUrlUserName != null
                      ? ImageHelper.getImage(post.imageUrlUserName!)
                      : const AssetImage("assets/images/avatar.jpg"),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(100),
              ),
            ),
          ),
          SizedBox(width: 8),
          Text(
            post.nameUserPadcast ?? "....",
            style: TextStyle(
              color: Colors.black,
              fontFamily: "dana",
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
