import 'package:flutter/widgets.dart';
import 'package:techblog/model/model.dart';

class NamePodcast extends StatelessWidget {
  final padcastListModel post;
  const NamePodcast({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 20, 40, 16),
      child: Row(
        children: [
          Text(
            "پادکست : ${post.namePadcast}",
            style: TextStyle(
              fontFamily: "dana",
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: const Color.fromARGB(255, 107, 107, 107),
            ),
          ),
        ],
      ),
    );
  }
}
