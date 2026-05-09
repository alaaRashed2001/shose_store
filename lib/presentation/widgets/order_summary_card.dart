import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shose_store/presentation/constants/app_color.dart';
import 'package:shose_store/presentation/extension/general_extension.dart';

class OrderSummaryCard extends StatefulWidget {
  final bool expandable;
  final bool initialExpanded;
  const OrderSummaryCard({
    super.key,
    this.expandable = true,
    this.initialExpanded = true,
  });

  @override
  State<OrderSummaryCard> createState() => _OrderSummaryCardState();
}

class _OrderSummaryCardState extends State<OrderSummaryCard> {
  late bool isExpanded;

  @override
  void initState() {
    super.initState();
    isExpanded = widget.initialExpanded;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: isExpanded ? 180.h : 80.h,
          width: double.infinity,
          padding: EdgeInsets.only(
            bottom: 8.h,
            top: 10.h,
            left: 16.w,
            right: 16.w,
          ),
          decoration: BoxDecoration(
           // color: AppColor.secondaryColor,
            borderRadius: BorderRadius.circular(20.w),
            border: Border.all(color: AppColor.primaryColor, width: 1),
          ),
          child: Column(
            spacing: 6.h,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Order Summary",
                    style: TextStyle(
                      fontSize: 18.sp,
                      color: AppColor.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  if (widget.expandable)
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isExpanded = !isExpanded;
                        });
                      },
                      child: Icon(
                        isExpanded ? Icons.expand_less : Icons.expand_more,
                        size: 24.sp,
                        color: AppColor.primaryColor,
                      ),
                    ),
                ],
              ),

              if (isExpanded) ...[
                _row("Sub-total", '444'.appCurrency()),
                _row("VAT (%)", "10.00".appCurrency()),
                _row("Shipping fee", "00.00".appCurrency()),

                Spacer(),

                Row(
                  children: List.generate(
                    30,
                    (_) => Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 1.w),
                        child: Container(
                          height: 2,
                          color: AppColor.primaryColor,
                        ),
                      ),
                    ),
                  ),
                ),
              ],

              _row("Total", "54.18".appCurrency(), isTotal: true),
            ],
          ),
        ),

        if (isExpanded) ...[
          Positioned(
            top: 120.h,
            left: -20,
            child: CircleAvatar(radius: 18.r,backgroundColor: Colors.white,),
          ),
          Positioned(
            top: 120.h,
            right: -20,
            child: CircleAvatar(radius: 18.r,backgroundColor: Colors.white,),
          ),
        ],
      ],
    );
  }

  Widget _row(String title, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: isTotal ? 18.sp : 16.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 16.sp : 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColor.fontColor,
          ),
        ),
      ],
    );
  }
}
