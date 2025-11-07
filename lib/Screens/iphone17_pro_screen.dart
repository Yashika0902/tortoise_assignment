import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:tortoise_assignment/Utils/app_colors.dart';
import 'package:tortoise_assignment/Utils/app_images.dart';
import 'package:tortoise_assignment/Widgets/add_cart_button.dart';
import 'package:tortoise_assignment/Widgets/color_list.dart';
import 'package:tortoise_assignment/Widgets/price_bar.dart';
import 'package:tortoise_assignment/Widgets/safety_notification.dart';
import 'package:tortoise_assignment/Widgets/scroll_bar.dart';
import 'package:tortoise_assignment/Widgets/shipping_notification.dart';
import 'package:tortoise_assignment/Widgets/specificaions.dart';
import 'package:tortoise_assignment/Widgets/storage_options.dart';

class IPhone17ProDetailsScreen extends StatelessWidget {
  const IPhone17ProDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "iPhone 17 Pro",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.sp),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [

          SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(4.w, 4.w, 4.w, 27.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShippingNotification(),
                Container(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        AppImages.iPhone17Pro,
                        width: double.infinity,
                        height: 40.h,
                        fit: BoxFit.fill,
                      ),
                      ScrollBar(),
                    ],
                  ),
                ),
                SizedBox(
                  height: 1.h,
                ),
                SafetyNotification(),
                SizedBox(
                  height: 3.h,
                ),
                Text("FINISH",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(
                  height: 0.8.h,
                ),
                Text("Pick a color",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 18.sp,
                    color: AppColors.black,
                  ),
                ),
                SizedBox(
                  height: 2.h,
                ),
                ColorList(),
                SizedBox(
                  height: 3.h,
                ),
                Text("STORAGE",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(
                  height: 0.8.h,
                ),
                Text("How much space do you need?",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 18.sp,
                    color: AppColors.black,
                  ),
                ),
                SizedBox(
                  height: 2.h,
                ),
                StorageOptions(),
                SizedBox(
                  height: 3.h,
                ),
                Image.asset(
                  AppImages.iPhone17ProDetails,
                  width: double.infinity,
                  height: 40.h,
                  fit: BoxFit.fill,
                ),
                SizedBox(
                  height: 3.h,
                ),
                Text("SPECIFICATIONS",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(
                  height: 1.h,
                ),
                Specifications()



              ],
            ),
          ),


          // Fixed bottom bar
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 25.h,
              padding: EdgeInsets.all(2.w),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Column(
                children:  [
                  PriceBar(),
                  SizedBox(height: 1.h),
                  AddCartButton(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
