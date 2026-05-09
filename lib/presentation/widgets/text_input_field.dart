import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shose_store/presentation/constants/app_color.dart';
import 'package:shose_store/presentation/extension/sized_box_extension.dart';
import 'package:shose_store/presentation/helpers/borders.dart';

class TextInputField extends StatefulWidget {
  final String? hintText;
  final String? label;
  final TextInputType? inputType;
  final TextInputAction? inputAction;
  final bool obscure;
  final TextEditingController controller;
  final Widget? prefixImage;
  final bool readOnly;
  final VoidCallback? onTapField;
  final bool isSearch;
  final Color hintColor;
  final Function(String)? onChanged;
  final Function(String _)? onSubmit;

  const TextInputField({
    super.key,
    this.hintText,
    this.label,
    this.inputType,
    this.inputAction,
    this.obscure = false,
    required this.controller,
    this.prefixImage,
    this.readOnly = false,
    this.onTapField,
    this.isSearch = false,
    this.hintColor = Colors.grey,

    this.onChanged,
    this.onSubmit,
  });

  @override
  State<TextInputField> createState() => _TextInputFieldState();
}

class _TextInputFieldState extends State<TextInputField> {
  late bool showPassword = widget.obscure;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label ?? "",
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14.sp),
          ),
          8.height,
        ],
        SizedBox(
          width: double.infinity,
          height: 52.h,
          child: TextField(
            controller: widget.controller,
            obscureText: widget.obscure ? showPassword : false,
            readOnly: widget.readOnly || widget.onTapField != null,
            onTap: widget.onTapField,
            onChanged: widget.onChanged,
            onSubmitted: widget.onSubmit,
            keyboardType: widget.inputType,
            textInputAction: widget.inputAction,
            textAlignVertical: TextAlignVertical.center,
            cursorColor: Colors.black,
            style: TextStyle(fontSize: 14.sp),
            decoration: InputDecoration(
              contentPadding: EdgeInsets.only(
                left: 20.w,
                right: 20.w,
                top: 14.h,
                bottom: 14.h,
              ),
              isDense: true,
              hintText: widget.hintText,
              hintStyle: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: widget.hintColor,
              ),
              filled: true,
              fillColor: widget.isSearch
                  ? AppColor.secondaryColor
                  : Colors.white,

              border: buildOutlineInputBorder(),
              enabledBorder: buildOutlineInputBorder(),
              focusedBorder: buildOutlineInputBorder(
                color: AppColor.primaryColor,
                width: 1.5,
              ),

              prefixIcon: widget.isSearch
                  ? Icon(Icons.search, size: 20.sp, color: Colors.grey)
                  : (widget.prefixImage),

              suffixIcon: widget.obscure
                  ? GestureDetector(
                      onTap: () => setState(() => showPassword = !showPassword),
                      child: Icon(
                        showPassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        size: 20.sp,
                        color: Colors.grey,
                      ),
                    )
                  : null,
            ),
          ),
        ),
      ],
    );
  }
}
