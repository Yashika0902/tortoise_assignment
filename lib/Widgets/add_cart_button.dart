import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:tortoise_assignment/Utils/app_colors.dart';

class AddCartButton extends StatelessWidget {
  const AddCartButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 7.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.buttonsGrey,
        borderRadius: BorderRadius.circular(20.sp),
      ),
      alignment: Alignment.center,
      child: Text(
        "Add to Cart",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 18.sp,
          color: AppColors.white,
        ),
      ),
    );
  }
}
