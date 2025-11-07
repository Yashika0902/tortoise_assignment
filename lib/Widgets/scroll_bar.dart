import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:tortoise_assignment/Utils/app_colors.dart';

class ScrollBar extends StatelessWidget {
  const ScrollBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 2.h,
      width: 18.w,
      decoration: BoxDecoration(
        color: AppColors.scrollGrey,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(
          4,
              (index) => Container(
            width: 1.h,
            height: 1.h,
            decoration: BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
