import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:tortoise_assignment/Utils/app_colors.dart';

class StorageOptions extends StatelessWidget {
  const StorageOptions({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> storageOptions = ["128GB", "256GB", "512GB", "1TB"];
    const int selectedIndex = 1;


    final double containerWidth = 28.w;

    return Wrap(
      spacing: 2.w,
      runSpacing: 2.h,
      children: List.generate(storageOptions.length, (index) {
        bool isSelected = index == selectedIndex;

        return Container(
          width: containerWidth,
          height: 7.h,
          decoration: BoxDecoration(
            border: Border.all(
                color: isSelected ? AppColors.selectGreen : AppColors.bgGrey),
            borderRadius: BorderRadius.circular(12.sp),
          ),
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isSelected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: isSelected ? AppColors.selectGreen : Colors.grey,
              ),
              SizedBox(width: 2.w),
              Text(
                storageOptions[index],
                style: TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 15.sp),
              ),
            ],
          ),
        );
      }),
    );
  }
}
