import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:techblog/core/constants/strings.dart';

class TitleShoMoladWrite extends StatelessWidget {
  const TitleShoMoladWrite({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(0, 0, 36, 10),
          child: SvgPicture.string(
            listSvg.svgstringLego,
            width: 30,
            height: 30,
          ),
        ),
        SizedBox(width: 10),
        Text(
          " .... دونسته هات رو با بقیه به اشتراک بذار",
          style: TextStyle(
            color: Colors.black,
            fontFamily: "dana",
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
