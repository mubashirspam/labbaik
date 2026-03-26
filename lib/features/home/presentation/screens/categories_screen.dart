import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:labbaik/core/theme/theme.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, size: 18.r, color: AppColors.textHeading),
          onPressed: () => context.pop(),
        ),
        title: Text('Categories', style: AppTextStyles.heading3),
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(AppSpacing.screenH),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 12.w,
          mainAxisSpacing: 12.h,
          childAspectRatio: 0.85,
        ),
        itemCount: 12,
        itemBuilder: (context, index) => _CategoryCard(
          title: _categories[index % _categories.length],
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final String title;

  const _CategoryCard({required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 50.r,
            height: 50.r,
            decoration: BoxDecoration(
              color: AppColors.inputBackground,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(Icons.category, size: 24.r, color: AppColors.primary),
          ),
          SizedBox(height: 8.h),
          Text(
            title,
            style: AppTextStyles.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

const List<String> _categories = [
  'Food',
  'Grocery',
  'Dessert',
  'Bakery',
  'Fast Food',
  'Beverages',
  'Pizza',
  'Burger',
  'Biryani',
  'Chinese',
  'South Indian',
  'North Indian',
];
