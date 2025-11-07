import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sizer/sizer.dart';
import 'package:tortoise_assignment/Utils/app_colors.dart';
import 'package:tortoise_assignment/Utils/app_icons.dart';

class Specifications extends StatelessWidget {
  const Specifications({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.bgGrey),
      ),
      child: Column(
        children: [
          SizedBox(height: 1.5.h),
          Container(
            height: 6.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: SvgPicture.asset(
                    height: 3.h,
                    width: 3.w,
                    AppIcons.screenExpand,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 7, right: 7, left: 7),
                  child: Container(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Screen size",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 17.sp,
                            color: AppColors.black,
                          ),
                        ),
                        Text("6.3 inches"),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 6.h,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: SvgPicture.asset(
                    height: 3.h,
                    width: 3.w,
                    AppIcons.camera,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 7, right: 7, left: 7),
                  child: Container(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [Text("Camera",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 17.sp,
                          color: AppColors.black,
                        ),
                      ), Text("Rear facing: 48 MP")],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 6.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: SvgPicture.asset(
                    height: 3.h,
                    width: 3.w,
                    AppIcons.storage,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 7, right: 7, left: 7),
                  child: Container(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Storage and RAM",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 17.sp,
                            color: AppColors.black,
                          ),
                        ),
                        Text("8 GB | 512 GB"),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 6.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,

              children: [
                Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: SvgPicture.asset(
                    height: 3.h,
                    width: 3.w,
                    AppIcons.battery,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 7, right: 7, left: 7),
                  child: Container(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Battery",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 17.sp,
                            color: AppColors.black,
                          ),
                        ),
                        Text("Up to 27 hours video playback"),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 6.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,

              children: [
                Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: SvgPicture.asset(
                    height: 3.h,
                    width: 3.w,
                    AppIcons.network,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 7, right: 7, left: 7),
                  child: Container(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [Text("Connectivity",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 17.sp,
                          color: AppColors.black,
                        ),
                      ), Text("5G")],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Divider(color: AppColors.bgGrey),
          ),
          SizedBox(height: 1.h),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Text(
                  "More details",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16.sp,
                    color: AppColors.darkGreen,
                  ),
                ),
              ),
              Spacer(),

              Padding(
                padding: const EdgeInsets.only(right: 15),
                child: SvgPicture.asset(
                  height: 2.h,
                  width: 2.w,
                  color: AppColors.darkGreen,
                  AppIcons.showMore,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
