import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:labbaik/core/theme/theme.dart';

class CategoryTabs extends StatefulWidget {
  const CategoryTabs({super.key});

  @override
  State<CategoryTabs> createState() => _CategoryTabsState();
}

class _CategoryTabsState extends State<CategoryTabs> {
  int _selectedCategory = 0;

  void _onCategorySelected(int index) {
    setState(() {
      _selectedCategory = index;
    });
  }

  final List<String> categories = ['Food', 'Grocery', 'Dineout'];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Row(
        spacing: 8.w,
        children: categories.map((category) {
          return Expanded(
            child: _CategoryTab(
              label: category,
              isSelected: _selectedCategory == categories.indexOf(category),
              onTap: () => _onCategorySelected(categories.indexOf(category)),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _CategoryTab extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback? onTap;

  const _CategoryTab({
    required this.label,
    required this.isSelected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 7.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.textHeading : AppColors.inputBackground,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: isSelected ? AppColors.textHeading : AppColors.border,
            width: 1.w,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: AppTextStyles.bodyMedium.copyWith(
              color: isSelected ? Colors.white : AppColors.textHeading,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
