import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sizer/sizer.dart';
import 'package:tortoise_assignment/Screens/choose_brand_screen.dart';
import 'package:tortoise_assignment/Utils/app_colors.dart';
import 'package:tortoise_assignment/Utils/app_icons.dart';

class EffectivePriceScreen extends StatelessWidget {
  const EffectivePriceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(

          height: 60.h,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("EFFECTIVE PRICE",
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),
              SizedBox(
                height: 1.h,
              ),
              Text(
                "The effective price is the device's cost after\n savings, based on your payroll structure.",
              ),
              SizedBox(height: 1.h),
              Padding(
                padding: const EdgeInsets.all(32.0),
                child: Container(
                  decoration: BoxDecoration(
                      border: Border.all(color: AppColors.bgGrey),
                    borderRadius: BorderRadius.circular(10),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey,
                          offset: const Offset(
                            5.0,
                            5.0,
                          ),
                          blurRadius: 10.0,
                          spreadRadius: 2.0,
                        ), //BoxShadow
                        BoxShadow(
                          color: Colors.white,
                          offset: const Offset(0.0, 0.0),
                          blurRadius: 0.0,
                          spreadRadius: 0.0,
                        ), //BoxShadow
                      ],

                  ),
                  height: 30.h,
                  child: Column(
                      children: [
                    Container(

                      height: 5.h,
                    child:  Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: Text("Tax slab",
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Spacer(),
                        Padding(
                          padding: const EdgeInsets.only(right: 15),
                          child: Text("30%",
                            style: TextStyle(
                                fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        )
      
                      ],
                    ),
                  ),
      
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: Divider(
                            color: AppColors.bgGrey,
                          ),
                        ),

                        Container(
                          height: 8.h,
                          child:  Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 5, left: 15, right: 15),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Effective price of the device",
                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.textGreen,
                                      ),
                                    ),
                                    Text("Price calculation on selected\n tax slab",
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        color: Colors.grey,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              Spacer(),
                              Padding(
                                padding: const EdgeInsets.only(right: 15),
                                child: Text("₹92,456*",
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.textGreen,
                                  ),
                                ),
                              )
      
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: Divider(
                            color: AppColors.bgGrey,
                          ),
                        ),

                        Container(
                          height: 8.h,
                          child:  Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 5, left: 15, right: 15),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Impact in monthly in-hand",
                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text("Your monthly in-hand salary will be\n reduced by this amount",
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        color: Colors.grey,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              Spacer(),
                              Padding(
                                padding: const EdgeInsets.only(right: 15),
                                child: Text("₹77,40*",
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              )
      
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: Divider(
                            color: AppColors.bgGrey,
                          ),
                        ),
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 15),
                              child: Text("Know more",
                                style: TextStyle(
                                  fontSize: 15.sp,
                                  color: AppColors.textGreen,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Spacer(),
      
                            Padding(
                              padding: const EdgeInsets.only(right: 15),
                              child: SvgPicture.asset(
                                  height: 2.h,
                                  width: 2.w,
                                  color: AppColors.textGreen,
                                  AppIcons.showMore),
                            )
      
                          ],
                        )
      
      
                      ]
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ChooseBrandScreen(),
                      ),
                    );
                  },
                  child: Container(
                    height: 7.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.buttonsGrey,
                      borderRadius: BorderRadius.circular(20.sp),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      "Okay! Understood",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18.sp,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ),
              )

            ],
          ),
        ),
      ),
    );
  }
}
