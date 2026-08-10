import 'package:flutter/material.dart';

class Customtextfield extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final FormFieldValidator<String>? validator;
  final TextInputType keyboardType;
  final TextDirection textDirection;
  final double width;
  final double height;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final double fontsize;
  final ValueChanged<String>? onChangedFun;
  final ValueChanged<String>? onSubmitted;
  final TextAlign textAlign;
  final bool? obscureText;
  final String? errorText;
  final TextInputAction textInputAction;
  final FocusNode focusNode;
  final FocusNode? nextFocus;
  final VoidCallback? onSuffixTap;
  const Customtextfield({
    super.key,
    this.onSuffixTap,
    required this.focusNode,
    required this.textInputAction,
    required this.hintText,
    required this.textAlign,
    required this.controller,
    this.validator,
    required this.keyboardType,
    required this.textDirection,
    required this.width,
    required this.height,
    this.prefixIcon,
    this.suffixIcon,
    required this.fontsize,
    this.onChangedFun,
    this.obscureText,
    this.errorText,
    this.onSubmitted,
    this.nextFocus,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      // height: height,
      child: Directionality(
        textDirection: textDirection,
        child: TextFormField(
          focusNode: focusNode,
          textInputAction: textInputAction,
          textAlign: textAlign,
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText ?? false,
          decoration: InputDecoration(
            hintText: hintText,
            prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
            suffixIcon: suffixIcon != null
                ? IconButton(onPressed: onSuffixTap, icon: Icon(suffixIcon))
                : null,
            errorText: errorText,
            errorStyle: TextStyle(
              color: Colors.red,
              fontFamily: "dana",
              fontSize: 12,
            ),
            hintStyle: TextStyle(
              color: Color.fromARGB(255, 153, 153, 153),
              fontFamily: "dana",
              fontSize: fontsize,
              fontWeight: FontWeight.w400,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.blue, width: 2),
            ),
          ),
          style: const TextStyle(
            color: Colors.black,
            fontFamily: "dana",
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
          validator: validator,
          onChanged: onChangedFun,
          onFieldSubmitted: (_) {
            if (nextFocus != null) {
              FocusScope.of(context).requestFocus(nextFocus);
            } else {
              FocusScope.of(context).unfocus();
            }
          },
        ),
      ),
    );
  }
}
