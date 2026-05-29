import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theme/theme.dart';

class RestaurantCategoryTabs extends StatefulWidget {
  const RestaurantCategoryTabs({super.key});

  @override
  State<RestaurantCategoryTabs> createState() => _RestaurantCategoryTabsState();
}

class _RestaurantCategoryTabsState extends State<RestaurantCategoryTabs> {
  final List<String> _categories = [
    'Signature',
    'Indian',
    'Chinese',
    'Spicy Specials',
  ];

  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(AppSpacing.screenH),
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: DecoratedBox(
        decoration: ShapeDecoration(
          color: AppColors.inputBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100.r),
            side: BorderSide(color: AppColors.divider),
          ),
        ),
        child: Row(
          children: List.generate(
            _categories.length,
            (index) => GestureDetector(
              onTap: () {
                setState(() {
                  _selectedIndex = index;
                });
              },
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 20.w,
                  vertical: 10.h,
                ),
                decoration: BoxDecoration(
                  color: _selectedIndex == index
                      ? AppColors.textHeading
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(100.r),
                ),
                child: Text(
                  _categories[index],
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                    color: _selectedIndex == index
                        ? Colors.white
                        : AppColors.textHeading,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
