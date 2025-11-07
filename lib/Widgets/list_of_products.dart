import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:tortoise_assignment/Screens/iphone16_pro_screen.dart';
import 'package:tortoise_assignment/Screens/iphone17_pro_screen.dart';
import 'package:tortoise_assignment/Utils/app_images.dart';

class ListOfProducts extends StatelessWidget {
  const ListOfProducts({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> brandImages = [
      AppImages.iPadPro,
      AppImages.iPhone15Plus,
      AppImages.iPhone15,
      AppImages.iPhone16,
      AppImages.iPhone16Plus,
      AppImages.iPhone16Pro,
      AppImages.iPhone16ProMax,
      AppImages.iPhone17Pro,
    ];

    final List<String> brandNames = [
      "iPad Pro",
      "iPhone 15 Plus",
      "iPhone 15",
      "iPhone 16",
      "iPhone 16 Plus",
      "iPhone 16 Pro",
      "iPhone 16 Pro Max",
      "iPhone 17 Pro",
    ];

    return GridView.builder(
      itemCount: brandImages.length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.8,
      ),
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            if (brandNames[index] == "iPhone 16 Pro") {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => IPhone16ProDetailsScreen(),
                ),
              );
            } else if (brandNames[index] == "iPhone 17 Pro") {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => IPhone17ProDetailsScreen(),
                ),
              );
            } else {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text("Info"),
                  content: const Text("Choose another product"),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("OK"),
                    ),
                  ],
                ),
              );
            }
          },

          child: Container(
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(12.sp),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  blurRadius: 5,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  brandImages[index],
                  width: 40.w,
                  height: 20.h,
                  fit: BoxFit.contain,
                ),
                SizedBox(height: 1.h),
                Text(
                  brandNames[index],
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16.sp,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
