import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:tortoise_assignment/Utils/app_colors.dart';
import 'package:tortoise_assignment/Widgets/list_of_brands.dart';
import 'package:tortoise_assignment/Widgets/list_of_products.dart';
import 'package:tortoise_assignment/Widgets/search_bar.dart';

class ChooseBrandScreen extends StatelessWidget {
  const ChooseBrandScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
          child: Column(
            children: [

              const SearchBarUI(),

              SizedBox(height: 2.h),


              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      //color: Colors.redAccent,
                      borderRadius: BorderRadius.circular(12.sp),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Search from popular brands",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: AppColors.black,
                          ),
                        ),
                        SizedBox(
                          height: 3.h,
                        ),
                        ListOfBrands(),
                        SizedBox(
                          height: 3.h,
                        ),
                        Text(
                          "Available devices",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: AppColors.black,
                          ),
                        ),
                        SizedBox(
                          height: 3.h,
                        ),
                        ListOfProducts()
                  
                  
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
