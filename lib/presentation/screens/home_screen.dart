import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shose_store/generated/assets.dart';
import 'package:shose_store/presentation/constants/app_color.dart';
import 'package:shose_store/presentation/extension/sized_box_extension.dart';
import 'package:shose_store/presentation/helpers/app_asset_helper.dart';
import 'package:shose_store/presentation/helpers/navigator_helper.dart';
import 'package:shose_store/presentation/screens/product_details_screen.dart';
import 'package:shose_store/presentation/widgets/build_category_chip.dart';
import 'package:shose_store/presentation/widgets/product_card.dart';
import 'package:shose_store/presentation/widgets/text_input_field.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late TextEditingController searchEditingController;
  final List<String> categories = [
    "All",
    "Tshirts",
    "Jeans",
    "Shoes",
    "Jackets",
  ];
  int selectedCategoryIndex = 0;

  @override
  void initState() {
    super.initState();
    searchEditingController = TextEditingController();
  }

  @override
  void dispose() {
    searchEditingController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsetsDirectional.only(start: 24.w, end: 24.w, top: 59.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Discover",
              style: TextStyle(fontSize: 32.sp, fontWeight: FontWeight.w600),
            ),

            16.height,
            Row(
              spacing: 10,
              children: [
                Expanded(
                  child: TextInputField(
                    controller: searchEditingController,
                    hintText: "Search for shoes",
                    inputType: TextInputType.text,
                    inputAction: TextInputAction.search,
                    isSearch: true,
                  ),
                ),
                Container(
                  width: 52.w,
                  height: 52.h,
                  decoration: BoxDecoration(
                    color: AppColor.primaryColor,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: AppAssetHelper.svgImage(
                    Assets.images.filter.path,
                    width: 24.w,
                    height: 24.h,
                    fit: BoxFit.scaleDown,
                  ),
                ),
              ],
            ),
            24.height,

            SizedBox(
              height: 35.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (context, index) => 10.width,
                itemBuilder: (context, index) {
                  return BuildCategoryChip(
                    label: categories[index],
                    isSelected: selectedCategoryIndex == index,
                    onTap: () {
                      setState(() {
                        selectedCategoryIndex = index;
                      });
                    },
                  );
                },
              ),
            ),
            20.height,

            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.only(bottom: 20.h),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.65,
                  crossAxisSpacing: 16.w,
                  mainAxisSpacing: 16.h,
                ),
                itemCount: 16,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () => NavigatorHelper.jump(
                      context,
                      screen: const ProductDetailsScreen(),
                    ),
                    child: const ProductCard(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
