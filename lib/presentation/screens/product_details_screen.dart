import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shose_store/data/temp.dart';
import 'package:shose_store/presentation/constants/app_color.dart';
import 'package:shose_store/presentation/extension/general_extension.dart';
import 'package:shose_store/presentation/helpers/app_asset_helper.dart';
import 'package:shose_store/presentation/helpers/navigator_helper.dart';
import 'package:shose_store/presentation/widgets/bottom_navigat_bar.dart';
import 'package:shose_store/presentation/widgets/custom_elevated_button.dart';
import 'package:shose_store/presentation/widgets/rating_stars.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Product Details"), centerTitle: true),
      body: Padding(
        padding: EdgeInsetsDirectional.only(start: 24.w, end: 24.w),
        child: Column(
          spacing: 8.h,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColor.secondaryColor,
                borderRadius: BorderRadius.circular(15.r),
              ),
              child: AppAssetHelper.cachedImage(shoseImage, height: 370.h),
            ),
            Text(
              "Fit Polo T Shirt",
              style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w600),
            ),
            RatingStars(rating: 3.5, totalReviews: 555),
            Text(
              "Blue T Shirt . Good for All Men and Suits for All of Them.Blue T Shirt . Good for All Men and Suits for All of Them",
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                color: AppColor.fontColor,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Price",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColor.fontColor,
                  ),
                ),
                Text(
                  "1,290".appCurrency(),
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColor.primaryColor,
                  ),
                ),
              ],
            ),
            CustomElevatedButton(
              buttonName: "Add to Cart",
              icon: Icon(Icons.shopping_cart_outlined, color: Colors.white),
              width: 190.w,
              height: 52.h,
              onPressed: () => NavigatorHelper.jump(
                context,
                screen: const BottomNavigateBar(initialPage: 1),
                replace: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
