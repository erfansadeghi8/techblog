import 'package:flutter/material.dart';

class TextShomodalWrite extends StatelessWidget {
  const TextShomodalWrite({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
      child: SizedBox(
        width: 350,
        child: Text(
          """فکر کن !!  اینجا بودنت به این معناست که یک گیک تکنولوژی هستی ...دونسته هات رو با جامعه‌ی گیک های فارسی زبان به اشتراک بذار""",
          style: TextStyle(
            fontFamily: "dana",
            fontSize: 14,
            fontWeight: FontWeight.w200,
            color: Color.fromARGB(255, 107, 107, 107),
          ),
        ),
      ),
    );
  }
}
