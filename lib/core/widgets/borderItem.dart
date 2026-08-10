import 'package:flutter/widgets.dart';

// ignore: camel_case_types
class borderitem extends StatelessWidget {
  const borderitem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 2,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        color: Color.fromARGB(255, 196, 196, 196),
      ),
    );
  }
}
