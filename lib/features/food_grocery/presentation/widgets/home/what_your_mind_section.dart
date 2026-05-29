import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:labbaik/core/theme/theme.dart';
import 'package:labbaik/core/network/api_response.dart';
import 'package:labbaik/core/widgets/app_network_image.dart';
import 'package:labbaik/features/food_grocery/domain/entities/food_category.dart';
import '../../providers/food_categories_provider.dart';
import '../../providers/restaurants_list_provider.dart';

class WhatYourMindSection extends ConsumerWidget {
  const WhatYourMindSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catState = ref.watch(foodCategoriesProvider);
    final selectedId = ref.watch(
      restaurantsListProvider.select((s) => s.selectedCategoryId),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
          ).copyWith(top: 10.h),
          child: Text('WHAT YOUR MIND?', style: AppTextStyles.titleMedium),
        ),
        SizedBox(height: 12.h),
        SizedBox(
          height: 100.h,
          child: catState.response.map(
            onInitial: () => const CategoryShimmer(),
            onLoading: () => const CategoryShimmer(),
            onCompleted: (categories) => categories.isEmpty
                ? Center(
                    child: Text(
                      'No categories available',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textBody,
                      ),
                    ),
                  )
                : ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final cat = categories[index];
                      return _MindCard(
                        category: cat,
                        isSelected: selectedId == cat.id,
                        onTap: () => ref
                            .read(restaurantsListProvider.notifier)
                            .filterByCategory(cat.id),
                      );
                    },
                  ),
            onError: (error) => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    error.message,
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.error,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  TextButton(
                    onPressed: () =>
                        ref.read(foodCategoriesProvider.notifier).refresh(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _MindCard extends StatelessWidget {
  final FoodCategory category;
  final bool isSelected;
  final VoidCallback onTap;

  const _MindCard({
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 100.w,
        child: Padding(
          padding: EdgeInsets.only(right: 10.w),
          child: Column(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),
                    border: isSelected
                        ? Border.all(color: AppColors.primary, width: 2)
                        : null,
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: AppNetworkImage(
                    url: category.image,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    errorIcon: Icons.fastfood_rounded,
                    errorIconColor: AppColors.primary,
                  ),
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                category.name,
                style: AppTextStyles.titleSmall.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isSelected ? AppColors.primary : null,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CategoryShimmer extends StatelessWidget {
  const CategoryShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
      itemCount: 6,
      itemBuilder: (context, index) => Container(
        width: 80.w,
        margin: EdgeInsets.only(right: 12.w),
        child: Column(
          children: [
            Container(
              height: 70.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                color: AppColors.surface,
              ),
            ),
            SizedBox(height: 6.h),
            Container(
              height: 10.h,
              width: 60.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4.r),
                color: AppColors.surface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
