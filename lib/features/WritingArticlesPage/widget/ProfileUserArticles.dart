import 'package:flutter/material.dart';
import 'package:techblog/core/Storage/storageService.dart';
import 'package:techblog/core/utils/image_helper.dart';

class ProfileUserArticles extends StatelessWidget {
  ProfileUserArticles({super.key});
  final storage = StorageService().getUser();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 0, 16, 0),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              image: DecorationImage(
                image: ImageHelper.getImage(storage["urlImageProfile"]),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 10),
          Text(
            storage["name"],
            style: TextStyle(
              color: Colors.black,
              fontFamily: "dana",
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(width: 4),
          Text(
            storage["family"],
            style: TextStyle(
              color: Colors.black,
              fontFamily: "dana",
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
