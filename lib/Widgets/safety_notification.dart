import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sizer/sizer.dart';
import 'package:tortoise_assignment/Utils/app_colors.dart';
import 'package:tortoise_assignment/Utils/app_icons.dart';

class SafetyNotification extends StatelessWidget {
  const SafetyNotification({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 5.h,
      decoration: BoxDecoration(color: AppColors.darkGreen),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SvgPicture.asset(
            height: 3.h,
            width: 3.w,
            AppIcons.shield,
            color: AppColors.limeGreen,
          ),
          SizedBox(width: 1.h),
          Text(
            "Protected with Tortoise Corporate Care",
            style: TextStyle(color: AppColors.limeGreen,
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
            ),

          ),
        ],
      ),
    );
  }
}
