import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shose_store/generated/assets.dart';
import 'package:shose_store/presentation/extension/sized_box_extension.dart';
import 'package:shose_store/presentation/helpers/app_asset_helper.dart';

mixin WarningDialogHelper {

 Future<void> warningDialog({
    required BuildContext context,
    required String title,
    required String subtitle,
    required String okButtonName,
    required Function onPressed,
    bool showCancelButton = false,
    bool barrierDismissible = false,
   Color dialogColor = Colors.red,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          elevation: 10,
          backgroundColor: Colors.white,
          child: Padding(
            padding: EdgeInsets.all(20.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
              AppAssetHelper.svgImage(Assets.images.warning.path,
                width: 78.sp,
                height: 78.sp,
              ),
                10.height,

                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: dialogColor,
                  ),
                ),

                10.height,

                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.black87,
                    height: 1.4,
                  ),
                ),

                25.height,

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (showCancelButton)
                      Expanded(
                        child: TextButton(
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.grey.shade200,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                          ),
                          onPressed: () {
                            if (Navigator.canPop(context)) {
                              Navigator.pop(context);
                            }
                          },
                          child: Text(
                            "cancel",
                            style: TextStyle(
                              color: Colors.black54,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    if (showCancelButton) 12.width,
                    Expanded(
                      child: TextButton(
                        style: TextButton.styleFrom(
                          backgroundColor: dialogColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                        ),
                        onPressed: () {
                          onPressed();
                        },
                        child: Text(
                          okButtonName,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
