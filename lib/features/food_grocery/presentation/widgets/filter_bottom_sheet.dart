import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/theme.dart';
import '../../data/models/restaurant_search_params.dart';
import '../providers/restaurants_list_provider.dart';

class FilterBottomSheet extends ConsumerStatefulWidget {
  const FilterBottomSheet({super.key});

  @override
  ConsumerState<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends ConsumerState<FilterBottomSheet> {
  int _selectedCategoryIndex = 0;
  late RestaurantSearchParams _currentParams;

  final List<String> _categories = [
    'Sort',
    'Delivery Type',
    'Explore',
    'Offers',
    'Ratings',
    'Veg/Non-veg',
    'Cuisine Type',
  ];

  @override
  void initState() {
    super.initState();
    _currentParams = ref.read(restaurantsListProvider.notifier).currentParams;
  }

  void _applyFilters() {
    ref.read(restaurantsListProvider.notifier).updateFilters(_currentParams);
    context.pop();
  }

  void _clearFilters() {
    setState(() {
      _currentParams = const RestaurantSearchParams(
        limit: 20,
        page: 1,
        sortBy: 'rating',
        order: 'asc',
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 595.h,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.vertical(top: Radius.circular(15.r)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 15.h),
          Center(
            child: Container(
              width: 30.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: const Color(0xFFD7DCE2),
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
          ),
          SizedBox(height: 20.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
            child: Text('Filters', style: AppTextStyles.titleLarge),
          ),
          SizedBox(height: 15.h),
          Divider(color: AppColors.divider, height: 1.h, thickness: 1.h),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left Categories
                Container(
                  width: 130.w,
                  color: AppColors.background,
                  child: ListView.builder(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    itemCount: _categories.length,
                    itemBuilder: (context, index) {
                      final isSelected = _selectedCategoryIndex == index;
                      return InkWell(
                        onTap: () {
                          setState(() {
                            _selectedCategoryIndex = index;
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 15.h,
                            horizontal: AppSpacing.screenH,
                          ),
                          child: Text(
                            _categories[index],
                            style: AppTextStyles.bodyLarge.copyWith(
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.textHeading,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                // Vertical Divider
                Container(width: 1.w, color: AppColors.divider),
                // Right Content
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.symmetric(
                      vertical: 10.h,
                      horizontal: AppSpacing.screenH,
                    ),
                    children: _buildRightContent(),
                  ),
                ),
              ],
            ),
          ),
          // Bottom Buttons
          Container(
            padding: EdgeInsets.all(AppSpacing.screenH),
            decoration: BoxDecoration(
              color: AppColors.background,
              border: Border(
                top: BorderSide(color: AppColors.divider, width: 1.w),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _clearFilters,
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100),
                      ),
                      side: BorderSide(
                        width: 1.w,

                        color: AppColors.textBody.withValues(alpha: 0.5),
                      ),
                    ),
                    child: Text(
                      'Clear Filters',
                      style: AppTextStyles.buttonSecondary.copyWith(
                        color: AppColors.textBody,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 15.w),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _applyFilters,
                    child: const Text('Apply'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildRightContent() {
    switch (_selectedCategoryIndex) {
      case 0:
        return _buildSortOptions();
      case 1:
        return _buildDeliveryTypeOptions();
      case 2:
        return _buildExploreOptions();
      case 3:
        return _buildOffersOptions();
      case 4:
        return _buildRatingsOptions();
      case 5:
        return _buildVegOptions();
      case 6:
        return _buildCuisineOptions();
      default:
        return [];
    }
  }

  Widget _buildRadioOption<T>({
    required String title,
    required T value,
    required T groupValue,
    required ValueChanged<T?> onChanged,
  }) {
    return InkWell(
      onTap: () => onChanged(value),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.bodyLarge.copyWith(
                  color: value == groupValue
                      ? AppColors.primary
                      : AppColors.textHeading,
                ),
              ),
            ),
            Icon(
              value == groupValue
                  ? Icons.radio_button_checked
                  : Icons.radio_button_off,
              color: value == groupValue
                  ? AppColors.primary
                  : AppColors.textHint,
              size: 20.r,
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildSortOptions() {
    final sortValue = '${_currentParams.sortBy}_${_currentParams.order}';
    return [
      _buildRadioOption<String>(
        title: 'Relevance (Default)',
        value: 'relevance_desc',
        groupValue: sortValue,
        onChanged: (val) {
          setState(() {
            _currentParams = _currentParams.copyWith(
              sortBy: 'relevance',
              order: 'desc',
            );
          });
        },
      ),
      _buildRadioOption<String>(
        title: 'Delivery Time',
        value: 'deliveryTime_asc',
        groupValue: sortValue,
        onChanged: (val) {
          setState(() {
            _currentParams = _currentParams.copyWith(
              sortBy: 'deliveryTime',
              order: 'asc',
            );
          });
        },
      ),
      _buildRadioOption<String>(
        title: 'Rating',
        value: 'rating_desc',
        groupValue: sortValue,
        onChanged: (val) {
          setState(() {
            _currentParams = _currentParams.copyWith(
              sortBy: 'rating',
              order: 'desc',
            );
          });
        },
      ),
      _buildRadioOption<String>(
        title: 'Cost: Low to High',
        value: 'cost_asc',
        groupValue: sortValue,
        onChanged: (val) {
          setState(() {
            _currentParams = _currentParams.copyWith(
              sortBy: 'cost',
              order: 'asc',
            );
          });
        },
      ),
      _buildRadioOption<String>(
        title: 'Cost: High to Low',
        value: 'cost_desc',
        groupValue: sortValue,
        onChanged: (val) {
          setState(() {
            _currentParams = _currentParams.copyWith(
              sortBy: 'cost',
              order: 'desc',
            );
          });
        },
      ),
    ];
  }

  List<Widget> _buildDeliveryTypeOptions() {
    return [
      Text(
        'Restaurant with',
        style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textBody),
      ),
      SizedBox(height: 10.h),
      _buildRadioOption<String?>(
        title: 'Free Delivery',
        value: 'free',
        groupValue: _currentParams.mode,
        onChanged: (val) {
          setState(() {
            _currentParams = _currentParams.copyWith(mode: val);
          });
        },
      ),
      _buildRadioOption<String?>(
        title: 'Express',
        value: 'express',
        groupValue: _currentParams.mode,
        onChanged: (val) {
          setState(() {
            _currentParams = _currentParams.copyWith(mode: val);
          });
        },
      ),
      _buildRadioOption<String?>(
        title: 'On-Demand',
        value: 'ondemand',
        groupValue: _currentParams.mode,
        onChanged: (val) {
          setState(() {
            _currentParams = _currentParams.copyWith(mode: val);
          });
        },
      ),
      _buildRadioOption<String?>(
        title: 'Schedule',
        value: 'schedule',
        groupValue: _currentParams.mode,
        onChanged: (val) {
          setState(() {
            _currentParams = _currentParams.copyWith(mode: val);
          });
        },
      ),
      _buildRadioOption<String?>(
        title: 'Take Away',
        value: 'takeaway',
        groupValue: _currentParams.mode,
        onChanged: (val) {
          setState(() {
            _currentParams = _currentParams.copyWith(mode: val);
          });
        },
      ),
    ];
  }

  List<Widget> _buildExploreOptions() {
    return [
      _buildRadioOption<bool?>(
        title: 'Top Restaurants',
        value: true,
        groupValue: _currentParams.isTopRestaurant,
        onChanged: (val) {
          setState(() {
            _currentParams = _currentParams.copyWith(
              isTopRestaurant: val,
              isNewVendor: false,
              isMostFavorite: false,
              isOnTimePreparation: false,
              isFrequentlyReordered: false,
            );
          });
        },
      ),
      _buildRadioOption<bool?>(
        title: 'Newly Added',
        value: true,
        groupValue: _currentParams.isNewVendor,
        onChanged: (val) {
          setState(() {
            _currentParams = _currentParams.copyWith(
              isTopRestaurant: false,
              isNewVendor: val,
              isMostFavorite: false,
              isOnTimePreparation: false,
              isFrequentlyReordered: false,
            );
          });
        },
      ),
      _buildRadioOption<bool?>(
        title: 'Most Favorite',
        value: true,
        groupValue: _currentParams.isMostFavorite,
        onChanged: (val) {
          setState(() {
            _currentParams = _currentParams.copyWith(
              isTopRestaurant: false,
              isNewVendor: false,
              isMostFavorite: val,
              isOnTimePreparation: false,
              isFrequentlyReordered: false,
            );
          });
        },
      ),
      _buildRadioOption<bool?>(
        title: 'On-Time Preparation',
        value: true,
        groupValue: _currentParams.isOnTimePreparation,
        onChanged: (val) {
          setState(() {
            _currentParams = _currentParams.copyWith(
              isTopRestaurant: false,
              isNewVendor: false,
              isMostFavorite: false,
              isOnTimePreparation: val,
              isFrequentlyReordered: false,
            );
          });
        },
      ),
      _buildRadioOption<bool?>(
        title: 'Frequently Reordered',
        value: true,
        groupValue: _currentParams.isFrequentlyReordered,
        onChanged: (val) {
          setState(() {
            _currentParams = _currentParams.copyWith(
              isTopRestaurant: false,
              isNewVendor: false,
              isMostFavorite: false,
              isOnTimePreparation: false,
              isFrequentlyReordered: val,
            );
          });
        },
      ),
    ];
  }

  List<Widget> _buildOffersOptions() {
    return [
      Text(
        'Restaurant with',
        style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textBody),
      ),
      SizedBox(height: 10.h),
      _buildRadioOption<bool?>(
        title: 'More Offers',
        value: true,
        groupValue: _currentParams.offersOnly,
        onChanged: (val) {
          setState(() {
            _currentParams = _currentParams.copyWith(offersOnly: val);
          });
        },
      ),
    ];
  }

  List<Widget> _buildRatingsOptions() {
    return [
      _buildRadioOption<double?>(
        title: '5 Star Ratings',
        value: 5.0,
        groupValue: _currentParams.rating,
        onChanged: (val) {
          setState(() {
            _currentParams = _currentParams.copyWith(rating: val);
          });
        },
      ),
      _buildRadioOption<double?>(
        title: '4.5+ Ratings',
        value: 4.5,
        groupValue: _currentParams.rating,
        onChanged: (val) {
          setState(() {
            _currentParams = _currentParams.copyWith(rating: val);
          });
        },
      ),
      _buildRadioOption<double?>(
        title: '4.0+ Ratings',
        value: 4.0,
        groupValue: _currentParams.rating,
        onChanged: (val) {
          setState(() {
            _currentParams = _currentParams.copyWith(rating: val);
          });
        },
      ),
      _buildRadioOption<double?>(
        title: '3.5+ Ratings',
        value: 3.5,
        groupValue: _currentParams.rating,
        onChanged: (val) {
          setState(() {
            _currentParams = _currentParams.copyWith(rating: val);
          });
        },
      ),
    ];
  }

  List<Widget> _buildVegOptions() {
    return [
      _buildRadioOption<String?>(
        title: 'Pure Veg',
        value: 'veg',
        groupValue: _currentParams.vegOnly == true
            ? 'veg'
            : (_currentParams.nonVegOnly == true ? 'nonveg' : null),
        onChanged: (val) {
          setState(() {
            _currentParams = _currentParams.copyWith(
              vegOnly: val == 'veg',
              nonVegOnly: val == 'nonveg',
            );
          });
        },
      ),
      _buildRadioOption<String?>(
        title: 'Non-Veg',
        value: 'nonveg',
        groupValue: _currentParams.vegOnly == true
            ? 'veg'
            : (_currentParams.nonVegOnly == true ? 'nonveg' : null),
        onChanged: (val) {
          setState(() {
            _currentParams = _currentParams.copyWith(
              vegOnly: val == 'veg',
              nonVegOnly: val == 'nonveg',
            );
          });
        },
      ),
    ];
  }

  List<Widget> _buildCuisineOptions() {
    final cuisines = [
      'Afghani',
      'American',
      'Andhra',
      'Arabian',
      'Asian',
      'Awadhi',
      'Bakery',
      'Japanese',
    ];
    return [
      Text(
        'Filter by Cuisine',
        style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textBody),
      ),
      SizedBox(height: 10.h),
      ...cuisines.map(
        (c) => _buildRadioOption<String?>(
          title: c,
          value: c.toLowerCase(),
          groupValue: _currentParams.cuisine,
          onChanged: (val) {
            setState(() {
              _currentParams = _currentParams.copyWith(cuisine: val);
            });
          },
        ),
      ),
    ];
  }
}
