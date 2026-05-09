import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shose_store/presentation/constants/app_color.dart';
import 'package:shose_store/presentation/extension/sized_box_extension.dart';

class CustomElevatedButton extends StatelessWidget {
  final String buttonName;
  final Function() onPressed;
  final bool isLoading;
  final double radius;
  final double? height;
  final double width;
  final Color? fontColor;
  final Color? backgroundColor;
  final Color? borderSide;
  final Widget? icon;

  const CustomElevatedButton({
    super.key,
    required this.buttonName,
    required this.onPressed,
    this.isLoading = false,
    this.radius = 10,
    this.height = 50,
    this.width = 325,
    this.fontColor = Colors.white,
    this.backgroundColor,
    this.borderSide,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width.w,
      height: height?.h,
      child: TextButton(
        onPressed: isLoading ? null : onPressed,
        style: TextButton.styleFrom(
          backgroundColor: backgroundColor ?? AppColor.primaryColor,
          padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 10.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius.r),
            side: BorderSide(color: borderSide ?? Colors.transparent, width: 1),
          ),
        ),
        child: isLoading
            ? Center(
                child: SizedBox(
                  width: 20.w,
                  height: 20.h,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    buttonName,
                    style: TextStyle(
                      color: fontColor,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (icon != null) ...[10.width, icon!],
                ],
              ),
      ),
    );
  }
}
