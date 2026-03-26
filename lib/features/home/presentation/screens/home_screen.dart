import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:labbaik/core/theme/theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: AppSpacing.screenTop),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
                child: _Header(),
              ),
              SizedBox(height: 20.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
                child: _SearchBar(),
              ),
              SizedBox(height: 25.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
                child: _AdBanner(),
              ),
              SizedBox(height: 20.h),
              _CategoryChips(),
              SizedBox(height: 24.h),
              _SectionHeader(title: 'TOP MOST RESTAURANT', onViewAll: () {}),
              SizedBox(height: 12.h),
              _TopRestaurants(),
              SizedBox(height: 24.h),
              _WhatYourMind(),
              SizedBox(height: 24.h),
              _DiscountBanner(),
              SizedBox(height: 24.h),
              _SectionHeader(title: 'MORE ON LABBAIK', onViewAll: () {}),
              SizedBox(height: 12.h),
              _MoreLabbaik(),
              SizedBox(height: 24.h),
              _FilterSortCategory(),
              SizedBox(height: 16.h),
              _RestaurantList(),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 23.r,
          backgroundColor: AppColors.primary,
          child: Icon(Icons.person, color: Colors.white, size: 24.r),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Location', style: AppTextStyles.caption),
              Row(
                children: [
                  Icon(Icons.location_on, size: 14.r, color: AppColors.primary),
                  SizedBox(width: 4.w),
                  Text('Home, B101, Musca.', style: AppTextStyles.bodyMedium),
                  Icon(Icons.keyboard_arrow_down, size: 14.r),
                ],
              ),
            ],
          ),
        ),
        Container(
          height: 36.h,
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(30.r),
          ),
          child: Center(
            child: Text(
              'GENIE',
              style: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.w800,
                color: AppColors.primary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52.h,
      decoration: BoxDecoration(
        color: AppColors.inputBackground,
        borderRadius: BorderRadius.circular(30.r),
        border: Border.all(color: AppColors.border.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          SizedBox(width: 20.w),
          Expanded(
            child: Text(
              "Search for 'Gadgets'",
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
            ),
          ),
          Icon(Icons.search, size: 18.r, color: AppColors.textHint),
          SizedBox(width: 16.w),
          Container(
            width: 1,
            height: 20.h,
            color: AppColors.textHint.withOpacity(0.8),
          ),
          SizedBox(width: 16.w),
          Icon(Icons.mic, size: 18.r, color: AppColors.textHint),
          SizedBox(width: 20.w),
        ],
      ),
    );
  }
}

class _AdBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110.h,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(5.r),
      ),
      child: Center(
        child: Text(
          'Special Offer for Winter',
          style: AppTextStyles.heading3.copyWith(color: Colors.white),
        ),
      ),
    );
  }
}

class _CategoryChips extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final categories = ['Food', 'Grocery', 'Dessert'];
    return SizedBox(
      height: 36.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
        itemCount: categories.length,
        separatorBuilder: (_, __) => SizedBox(width: 8.w),
        itemBuilder: (_, index) {
          final isSelected = index == 0;
          return Chip(
            label: Text(categories[index]),
            backgroundColor: isSelected ? AppColors.textHeading : Colors.white,
            labelStyle: AppTextStyles.bodyMedium.copyWith(
              color: isSelected ? Colors.white : AppColors.textHeading,
            ),
            side: BorderSide(color: AppColors.border),
          );
        },
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onViewAll;

  const _SectionHeader({required this.title, required this.onViewAll});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
          TextButton(
            onPressed: onViewAll,
            child: Text('View All', style: AppTextStyles.captionLink),
          ),
        ],
      ),
    );
  }
}

class _TopRestaurants extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
        itemCount: 3,
        separatorBuilder: (_, __) => SizedBox(width: 12.w),
        itemBuilder: (_, index) => _RestaurantCard(),
      ),
    );
  }
}

class _RestaurantCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160.w,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.vertical(top: Radius.circular(8.r)),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 8.h,
                    left: 8.w,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      child: Text(
                        '40% OFF',
                        style: AppTextStyles.caption.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(8.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Restaurant Name', style: AppTextStyles.bodyMedium),
                Text('4.2 • 45 mins', style: AppTextStyles.caption),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WhatYourMind extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
          child: Text(
            'WHAT YOUR MIND?',
            style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
        SizedBox(height: 12.h),
        SizedBox(
          height: 100.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
            itemCount: 4,
            separatorBuilder: (_, __) => SizedBox(width: 12.w),
            itemBuilder: (_, index) => _MindCard(),
          ),
        ),
      ],
    );
  }
}

class _MindCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80.w,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Center(
        child: Text('Item', style: AppTextStyles.bodyMedium),
      ),
    );
  }
}

class _DiscountBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
      child: Container(
        height: 100.h,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Center(
          child: Text(
            'Get your 30% Discount',
            style: AppTextStyles.heading3.copyWith(color: Colors.white),
          ),
        ),
      ),
    );
  }
}

class _MoreLabbaik extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
        itemCount: 3,
        separatorBuilder: (_, __) => SizedBox(width: 12.w),
        itemBuilder: (_, index) => _MoreCard(),
      ),
    );
  }
}

class _MoreCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100.w,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Center(
        child: Text('More', style: AppTextStyles.bodyMedium),
      ),
    );
  }
}

class _FilterSortCategory extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
      child: Row(
        children: [
          _FilterChip(label: 'Filter', icon: Icons.filter_list),
          SizedBox(width: 8.w),
          _FilterChip(label: 'Sort by', icon: Icons.sort),
          SizedBox(width: 8.w),
          _FilterChip(label: 'Category', icon: Icons.category),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final IconData icon;

  const _FilterChip({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16.r),
          SizedBox(width: 4.w),
          Text(label, style: AppTextStyles.bodyMedium),
        ],
      ),
    );
  }
}

class _RestaurantList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '123 Restaurants to explore',
            style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 16.h),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 3,
            separatorBuilder: (_, __) => SizedBox(height: 16.h),
            itemBuilder: (_, index) => _RestaurantListItem(),
          ),
        ],
      ),
    );
  }
}

class _RestaurantListItem extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120.h,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: [
          Container(
            width: 120.w,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.horizontal(left: Radius.circular(8.r)),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 12.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Restaurant Name', style: AppTextStyles.bodyLarge),
                  SizedBox(height: 4.h),
                  Text('4.2 (0.6k) • 35-40 mins', style: AppTextStyles.caption),
                  SizedBox(height: 4.h),
                  Text('South Indian | Sweets', style: AppTextStyles.caption),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
