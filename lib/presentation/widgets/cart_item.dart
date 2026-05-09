import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shose_store/data/temp.dart';
import 'package:shose_store/presentation/constants/app_color.dart';
import 'package:shose_store/presentation/extension/general_extension.dart';
import 'package:shose_store/presentation/helpers/app_asset_helper.dart';
import 'package:shose_store/presentation/widgets/quantity_selector.dart';

class CartItemWidget extends StatelessWidget {
  const CartItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 107.h,
      padding: EdgeInsets.only(
        top: 14.h,
        bottom: 14.h,
        left: 15.w,
        right: 15.w,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: AppColor.secondaryColor, width: 1),
      ),
      child: Row(
        spacing: 16.w,
        children: [
          Container(
            width: 83.w,
            height: 79.h,
            decoration: BoxDecoration(
              color: AppColor.secondaryColor,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: AppAssetHelper.cachedImage(shoseImage),
            ),
          ),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Regular Fit Slogan",
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                    const Icon(
                      Icons.delete_outline_rounded,
                      color: Colors.red,
                      size: 20,
                    ),
                  ],
                ),

                Text(
                  "Size L",
                  style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                ),
Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "1,290".appCurrency(),
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),

                    const QuantitySelector(),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
