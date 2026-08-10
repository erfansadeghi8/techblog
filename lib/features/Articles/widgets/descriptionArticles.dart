import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:techblog/core/constants/app_sizes.dart';

class DescriptionArticles extends StatelessWidget {
  final String? description;
  const DescriptionArticles({super.key, this.description});
  @override
  Widget build(BuildContext context) {
    if (description == null || description!.trim().isEmpty) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
      child: Html(
        data: description ?? "",
        style: {
          "body": Style(
            color: Colors.black,
            fontFamily: "dana",
            fontSize: FontSize(AppSizes.fontLG),
            fontWeight: FontWeight.w400,
          ),
        },
      ),
    );
  }
}
