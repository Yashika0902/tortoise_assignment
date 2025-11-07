import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:tortoise_assignment/Utils/app_colors.dart';
import 'package:tortoise_assignment/Utils/app_logos.dart';

class ListOfBrands extends StatelessWidget {
  const ListOfBrands({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 10.h,
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            height: 10.h,
            width: 20.w,
            decoration: BoxDecoration(
                color: Colors.grey[200],
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  AppLogos.apple,
                ),
                Text("Apple")
              ],
            ),
          ),
          Container(
            height: 12.h,
            width: 20.w,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  height: 5.h,
                  width: 5.h,
                  AppLogos.google,
                ),
                Text("Google")
              ],
            ),
          ),
          Container(
            height: 12.h,
            width: 20.w,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  height: 5.h,
                  width: 5.h,
                  AppLogos.samsung,
                ),
                Text("Samsung")
              ],
            ),
          ),
          Container(
            height: 12.h,
            width: 20.w,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  height: 5.h,
                  width: 5.h,
                  AppLogos.onePlus,
                ),
                Text("One Plus")
              ],
            ),
          )
        ],
      ),

    );
  }
}
