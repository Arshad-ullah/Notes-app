import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:notes_app/src/core/constants/colors.dart';

class NoteTextField extends StatelessWidget {
  const NoteTextField({
    super.key,
    required this.controller,
    this.hintText = '',
    this.style,
    this.hintStyle,
    this.textInputAction,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.sentences,
    this.maxLines,
    this.minLines,
    this.expands = false,
    this.textAlignVertical,
  });

  final TextEditingController controller;
  final String hintText;
  final TextStyle? style;
  final TextStyle? hintStyle;
  final TextInputAction? textInputAction;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final int? maxLines;
  final int? minLines;
  final bool expands;
  final TextAlignVertical? textAlignVertical;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: style,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: hintStyle,
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColor.transparent),
          borderRadius: BorderRadius.circular(10.r),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColor.transparent),
          borderRadius: BorderRadius.circular(10.r),
        ),
        border: InputBorder.none,
      ),
      textInputAction: textInputAction,
      keyboardType: keyboardType,
      textCapitalization: textCapitalization,
      maxLines: maxLines,
      minLines: minLines,
      expands: expands,
      textAlignVertical: textAlignVertical,
    );
  }
}
