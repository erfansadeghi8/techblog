import 'package:flutter/widgets.dart';
import 'package:techblog/core/constants/app_sizes.dart';
import 'package:techblog/model/model.dart';

class TextArticles extends StatelessWidget {
  final ListArticlesModal post;
  const TextArticles({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
      child: Center(
        child: Text(
          // متن کوتاه مورد نطر برموط به مقاله
          post.titleArticles ?? "",
          style: TextStyle(
            fontFamily: "dana",
            fontSize: AppSizes.fontLG,
            fontWeight: FontWeight.w400,
            color: const Color.fromARGB(255, 107, 107, 107),
          ),
        ),
      ),
    );
  }
}
