import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:tortoise_assignment/Screens/effective_price_screen.dart';
import 'package:tortoise_assignment/Utils/app_colors.dart';

class PriceBar extends StatelessWidget {
  const PriceBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.sp),

        color: Colors.white,
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 12.h,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12),
                  bottomLeft: Radius.circular(12),
                ),
              ),
              alignment: Alignment.center,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 15.sp),
                    child: Text(
                      "DEVICE PRICE",
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.black,
                      ),
                    ),
                  ),
                  SizedBox(height: 1.h),
                  Text(
                    "₹67.34",
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black,
                    ),
                  ),
                  Text(
                    "Monthly deduction ₹9.23",
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  )
                ],
              ),
            ),
          ),

          Container(
            width: 1,
            height: 12.h,
            color: Colors.grey,
          ),

          // Effective Price with InkWell
          Expanded(
            child: InkWell(
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(12),
                bottomRight: Radius.circular(12),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>  EffectivePriceScreen(),
                  ),
                );
              },
              child: Container(
                height: 12.h,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(12),
                    bottomRight: Radius.circular(12),
                  ),
                  border: Border.all(
                    color: AppColors.limeGreen, // always show lime green border
                    width: 2,
                  ),
                ),
                alignment: Alignment.center,
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 15.sp),
                      child: Text(
                        "EFFECTIVE PRICE",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textGreen,
                        ),
                      ),
                    ),
                    SizedBox(height: 1.h),
                    Text(
                      "₹67.34",
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textGreen,
                      ),
                    ),
                    Text(
                      "Impact in net-salary",
                      style: TextStyle(
                        color: AppColors.textGreen,
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

