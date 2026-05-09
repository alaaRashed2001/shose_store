import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

mixin AccountWidgetsMixin {
  static Widget buildAccountDivider() {
    return Divider(
      height: 1,
      thickness: 1,
      color: const Color(0xFFECECEC),
      indent: 64.w,
      endIndent: 24.w,
    );
  }

  static Widget buildSectionSeparator() {
    return Divider(
      height: 20.h,
      thickness: 8.h,
      color: const Color(0xFFF5F5F5),
    );
  }
}
