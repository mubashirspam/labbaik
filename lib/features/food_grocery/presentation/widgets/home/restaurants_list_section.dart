import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:labbaik/core/theme/theme.dart';
import 'package:labbaik/core/network/api_response.dart';
import 'package:labbaik/features/food_grocery/domain/entities/restaurant.dart';
import '../../providers/restaurants_list_provider.dart';
import 'restaurant_shimmer.dart';
import 'restaurant_list_card.dart';

class RestaurantsListSection extends ConsumerWidget {
  const RestaurantsListSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(restaurantsListProvider);

    return state.listResponse.map(
      onInitial: () => const RestaurantsListShimmer(),
      onLoading: () => const RestaurantsListShimmer(),
      onCompleted: (_) => _buildList(context, ref, state),
      onError: (error) => Column(
        children: [
          if (state.restaurants.isNotEmpty)
            _buildRestaurantItems(state.restaurants),
          Center(
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: Column(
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
                        ref.read(restaurantsListProvider.notifier).refresh(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    WidgetRef ref,
    RestaurantsListState state,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
          ).copyWith(top: 10.h),
          child: Text(
            '${state.restaurants.length} Restaurants to explore',
            style: AppTextStyles.titleLarge,
          ),
        ),
        SizedBox(height: 12.h),
        _buildRestaurantItems(state.restaurants),
        if (state.isLoadingMore)
          Padding(
            padding: EdgeInsets.all(AppSpacing.md),
            child: const Center(child: CircularProgressIndicator()),
          )
        else if (state.hasMore)
          Center(
            child: TextButton(
              onPressed: () =>
                  ref.read(restaurantsListProvider.notifier).loadMore(),
              child: Text(
                'Load More',
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildRestaurantItems(List<Restaurant> restaurants) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: restaurants.length,
      itemBuilder: (context, index) =>
          RestaurantListCard(restaurant: restaurants[index]),
    );
  }
}
