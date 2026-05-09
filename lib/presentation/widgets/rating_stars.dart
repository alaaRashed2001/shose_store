import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shose_store/presentation/constants/app_color.dart';

class RatingStars extends StatefulWidget {
  final double rating;
  final int totalReviews;
  final double starSize;
  final bool showReviews;
  const RatingStars({
    super.key,
    required this.rating,
    required this.totalReviews,
    this.starSize = 20,
    this.showReviews = true,
  });

  @override
  State<RatingStars> createState() => _RatingStarsState();
}

class _RatingStarsState extends State<RatingStars>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<double>> _starAnimations;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _starAnimations = List.generate(
      5,
      (index) => CurvedAnimation(
        parent: _controller,
        curve: Interval(index * 0.15, 1, curve: Curves.easeOutBack),
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    int fullStars = widget.rating.floor();
    bool hasHalfStar = (widget.rating - fullStars) >= 0.5;

    return Row(
      spacing: 4.w,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ...List.generate(5, (index) {
          IconData icon;
          if (index < fullStars) {
            icon = Icons.star;
          } else if (index == fullStars && hasHalfStar) {
            icon = Icons.star_half;
          } else {
            icon = Icons.star_border;
          }

          return ScaleTransition(
            scale: _starAnimations[index],
            child: Icon(
              icon,
              color: index < fullStars || (index == fullStars && hasHalfStar)
                  ? Colors.amber
                  : AppColor.secondaryColor,
              size: widget.starSize.sp,
            ),
          );
        }),

        FadeTransition(
          opacity: _controller,
          child: Text(
            "${widget.rating.toStringAsFixed(1)}/5",
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
        ),

        if (widget.showReviews) ...[
          FadeTransition(
            opacity: _controller,
            child: Text(
              "(${widget.totalReviews} reviews)",
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w500,
                color: Colors.grey[600],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
