import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sizer/sizer.dart';
import 'package:tortoise_assignment/Utils/app_colors.dart';
import 'package:tortoise_assignment/Utils/app_icons.dart';

class ShippingNotification extends StatelessWidget {
  const ShippingNotification({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 5.h,
      decoration: BoxDecoration(color: AppColors.cream),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SvgPicture.asset(
            height: 3.h,
            width: 3.w,
            AppIcons.truck,
            color: AppColors.brown,
          ),
          SizedBox(width: 1.h),
          Text(
            "Shipping starts from 19th October onwards",
            style: TextStyle(color: AppColors.brown,
              fontSize: 15.sp,
              fontWeight: FontWeight.bold,
            ),

          ),
        ],
      ),
    );
  }
}
