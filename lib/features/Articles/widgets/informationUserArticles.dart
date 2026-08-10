import 'package:flutter/material.dart';
import 'package:techblog/core/constants/app_sizes.dart';
import 'package:techblog/core/utils/dateHelper.dart';
import 'package:techblog/core/utils/image_helper.dart';
import 'package:techblog/model/model.dart';

class InformationUserArticles extends StatelessWidget {
  final ListArticlesModal post;
  const InformationUserArticles({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSizes.md),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          //عکس پرفایا شخص مورد نظر  مربوز به مقاله
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: post.imageUserArticles != null
                    ? ImageHelper.getImage(post.imageUserArticles!)
                    : const AssetImage("assets/images/avatar.jpg"),
                fit: BoxFit.cover,
              ),
              borderRadius: BorderRadius.circular(100),
            ),
          ),
          SizedBox(width: 8),
          // اسم شخص موزد نظر  مقاله
          Text(
            post.userNameArticles ?? "",
            style: TextStyle(
              color: Colors.black,
              fontFamily: "dana",
              fontSize: AppSizes.fontMD,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(width: 16),
          // تاریخ اخرین  بازدید
          Text(
            // ignore: dead_code
            post.dateArticles != null ? timeAgo(post.dateArticles!) : "",
            style: TextStyle(
              color: Color.fromARGB(255, 112, 112, 112),
              fontFamily: "dana",
              fontSize: AppSizes.fontMD,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
