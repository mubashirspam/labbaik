import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:labbaik/core/theme/theme.dart';
import 'package:labbaik/core/network/api_response.dart';
import '../../providers/top_restaurants_provider.dart';
import 'restaurant_shimmer.dart';
import 'top_restaurant_card.dart';

class TopRestaurantsSection extends ConsumerWidget {
  const TopRestaurantsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(topRestaurantsProvider);

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
          ).copyWith(top: 10.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('TOP MOST RESTAURANT', style: AppTextStyles.titleMedium),
              Text(
                'View All',
                style: AppTextStyles.titleSmall.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12.h),
        state.response.map(
          onInitial: () => const TopRestaurantShimmer(),
          onLoading: () => const TopRestaurantShimmer(),
          onCompleted: (restaurants) => restaurants.isEmpty
              ? Center(
                  child: Text(
                    'No restaurants found',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textBody,
                    ),
                  ),
                )
              : SizedBox(
                  height: 200.h,
                  child: ListView.builder(
                    // shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.only(left: AppSpacing.md),
                    itemCount: restaurants.length,
                    itemBuilder: (context, index) =>
                        TopRestaurantCard(restaurant: restaurants[index]),
                  ),
                ),
          onError: (error) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  error.message,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.error,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 8.h),
                TextButton(
                  onPressed: () =>
                      ref.read(topRestaurantsProvider.notifier).refresh(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
