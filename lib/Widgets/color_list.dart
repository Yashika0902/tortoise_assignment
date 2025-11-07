import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:tortoise_assignment/Utils/app_colors.dart';

class ColorList extends StatefulWidget {
  const ColorList({super.key});

  @override
  State<ColorList> createState() => _ColorListState();
}

class _ColorListState extends State<ColorList> {
  int selectedIndex = 0;

  final List<Color> colors = [
    Colors.black,
    Colors.grey,
    Colors.amber,
    Colors.red,
    Colors.green,
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: List.generate(colors.length, (index) {
        bool isSelected = selectedIndex == index;
        return Padding(
          padding: EdgeInsets.only(right: 2.w),
          child: GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            child: Container(
              width: 5.h,
              height: 5.h,
              decoration: BoxDecoration(
                color: colors[index],
                shape: BoxShape.circle,
                border: isSelected
                    ? Border.all(color: AppColors.selectGreen, width: 2)
                    : null,
              ),
            ),
          ),
        );
      }),
    );
  }
}
