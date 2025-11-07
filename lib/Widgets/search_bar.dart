import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sizer/sizer.dart';
import 'package:tortoise_assignment/Utils/app_colors.dart';
import 'package:tortoise_assignment/Utils/app_icons.dart';

class SearchBarUI extends StatelessWidget {
  const SearchBarUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 5.h,
          width: 5.h,
          decoration: BoxDecoration(
            color: AppColors.bgGrey,
            borderRadius: BorderRadius.circular(50),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SvgPicture.asset(
              AppIcons.backwardArrow,
              color: AppColors.white,
            ),
          ),
        ),
        SizedBox(width: 5.w),
        Expanded(
          child: Container(
            height: 8.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.bgGrey,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.black),
            ),
            child: Row(
              children: [
                //search icon
                SizedBox(width: 5.w,),
                SvgPicture.asset(
                  height: 3.h,
                  width: 3.w,
                  AppIcons.search,
                  color: AppColors.black,
                ),
                SizedBox(width: 3.w,),
                Container(
                  width: 25.w,
                  height: 5.h,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          "Apple",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        )

                      ),
                      SizedBox(width: 5.w,),
                      SvgPicture.asset(
                        height: 3.h,
                        width: 3.w,
                       AppIcons.cancel,
                        color: AppColors.black,
                      ),
                    ],
                  ),
                ),

                //brand text
                //cross
              ],
            ),
          ),
        ),
      ],
    );
  }
}
