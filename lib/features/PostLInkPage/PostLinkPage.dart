import 'package:flutter/material.dart';
import 'package:techblog/core/utils/image_helper.dart';
import '../../model/model.dart';

class PostLinkPage extends StatelessWidget {
  final ItemImageListModal post;
  const PostLinkPage({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(title: Text(post.userItemList!)),
      body: Center(
        child: Column(
          children: [
            Image(
              image: ImageHelper.getImage("${post.imageItemList}"),
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            SizedBox(height: 20),
            Center(
              child: Text(
                textAlign: TextAlign.center,
                post.titleItemList!,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontFamily: "dana",
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
