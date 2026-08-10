import 'package:flutter/widgets.dart';
import 'package:techblog/core/constants/app_sizes.dart';
import 'package:techblog/core/constants/colors.dart';
import 'package:techblog/features/Articles/widgets/ImageLinkOneArticles.dart';
import 'package:techblog/model/model.dart';

class TextDownArticles extends StatelessWidget {
  final ListArticlesModal post;
  const TextDownArticles({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 0, 0, 40),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 40, 20, 0),
              child: Text(
                "نوشته های مرتبط",
                style: TextStyle(
                  color: ColorsItem.titleTextColor,
                  fontFamily: "dana",
                  fontWeight: FontWeight.bold,
                  fontSize: AppSizes.fontlg2,
                ),
              ),
            ),
          ),
          Imagelinkonearticles(post: post),
        ],
      ),
    );
  }
}
