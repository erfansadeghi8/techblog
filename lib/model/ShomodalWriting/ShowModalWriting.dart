import 'package:flutter/material.dart';
import 'package:techblog/model/ShomodalWriting/widget/ShoModalButtonArticle.dart';
import 'package:techblog/model/ShomodalWriting/widget/ShoModalButtonpodcast.dart';
import 'package:techblog/model/ShomodalWriting/widget/TextShomodalWrite.dart';
import 'package:techblog/model/ShomodalWriting/widget/TitleShomoladWrite.dart';

class ShowModalWriting extends StatelessWidget {
  const ShowModalWriting({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      width: double.infinity,
      height: 280,
      child: Padding(
        padding: EdgeInsetsGeometry.fromLTRB(0, 35, 0, 20),
        child: Column(
          children: [
            TitleShoMoladWrite(),
            SizedBox(height: 10),
            TextShomodalWrite(),
            SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [ShoModalButtonArticle(), ShoModalButtonpodcast()],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
