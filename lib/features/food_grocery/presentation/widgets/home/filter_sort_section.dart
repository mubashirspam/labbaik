import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:labbaik/core/theme/theme.dart';
import '../../providers/food_categories_provider.dart';
import '../../providers/restaurants_list_provider.dart';

class FilterSortSection extends ConsumerStatefulWidget {
  final VoidCallback? onFilterTap;

  const FilterSortSection({super.key, this.onFilterTap});

  @override
  ConsumerState<FilterSortSection> createState() => _FilterSortSectionState();
}

class _FilterSortSectionState extends ConsumerState<FilterSortSection> {
  final _sortKey = GlobalKey();
  final _categoryKey = GlobalKey();
  bool _isSortOpen = false;

  static const _sortOptions = [
    ('Relevance (Default)', 'rating', 'asc'),
    ('Delivery Time', 'deliveryTime', 'asc'),
    ('Rating', 'rating', 'desc'),
    ('Cost: Low to High', 'cost', 'asc'),
    ('Cost: High to Low', 'cost', 'desc'),
  ];

  Future<void> _showSortMenu() async {
    final renderBox = _sortKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null) return;
    final offset = renderBox.localToGlobal(Offset.zero);
    final size = renderBox.size;
    final appliedParams = ref.read(restaurantsListProvider).appliedParams;
    final currentKey = '${appliedParams.sortBy}_${appliedParams.order}';

    setState(() => _isSortOpen = true);

    final result = await showMenu<String>(
      context: context,
      elevation: 4,
      color: AppColors.background,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      position: RelativeRect.fromLTRB(
        offset.dx,
        offset.dy + size.height + 4,
        MediaQuery.of(context).size.width - offset.dx - size.width,
        0,
      ),
      items: _sortOptions.map((opt) {
        final optKey = '${opt.$2}_${opt.$3}';
        final isSelected = optKey == currentKey;
        return PopupMenuItem<String>(
          value: optKey,
          height: 44.h,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                opt.$1,
                style: AppTextStyles.bodyLarge.copyWith(
                  color: isSelected ? AppColors.primary : AppColors.textHeading,
                ),
              ),
              Icon(
                isSelected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: isSelected ? AppColors.primary : AppColors.textHint,
                size: 18.sp,
              ),
            ],
          ),
        );
      }).toList(),
    );

    if (mounted) setState(() => _isSortOpen = false);

    if (result != null && mounted) {
      final idx = result.lastIndexOf('_');
      final sortBy = result.substring(0, idx);
      final order = result.substring(idx + 1);
      ref.read(restaurantsListProvider.notifier).updateSort(sortBy, order);
    }
  }

  Future<void> _showCategoryMenu() async {
    final renderBox =
        _categoryKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null) return;
    final offset = renderBox.localToGlobal(Offset.zero);
    final size = renderBox.size;
    final categories = ref.read(foodCategoriesProvider).response.data ?? [];
    if (categories.isEmpty) return;
    final selectedId = ref.read(restaurantsListProvider).selectedCategoryId;

    final result = await showMenu<String>(
      context: context,
      elevation: 4,
      color: AppColors.background,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      position: RelativeRect.fromLTRB(
        offset.dx,
        offset.dy + size.height + 4,
        MediaQuery.of(context).size.width - offset.dx - size.width,
        0,
      ),
      items: [
        PopupMenuItem<String>(
          value: '__all__',
          height: 40.h,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'All Categories',
                style: AppTextStyles.bodyLarge.copyWith(
                  color: selectedId == null
                      ? AppColors.primary
                      : AppColors.textHeading,
                ),
              ),
              Icon(
                selectedId == null
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: selectedId == null
                    ? AppColors.primary
                    : AppColors.textHint,
                size: 18.sp,
              ),
            ],
          ),
        ),
        ...categories.map((cat) {
          final isSelected = cat.id == selectedId;
          return PopupMenuItem<String>(
            value: cat.id,
            height: 44.h,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    cat.name,
                    style: AppTextStyles.bodyLarge.copyWith(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.textHeading,
                    ),
                  ),
                ),
                Icon(
                  isSelected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  color: isSelected ? AppColors.primary : AppColors.textHint,
                  size: 18.sp,
                ),
              ],
            ),
          );
        }),
      ],
    );

    if (result != null && mounted) {
      if (result == '__all__') {
        if (selectedId != null) {
          ref
              .read(restaurantsListProvider.notifier)
              .filterByCategory(selectedId);
        }
      } else {
        ref.read(restaurantsListProvider.notifier).filterByCategory(result);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(restaurantsListProvider);
    final filterCount = state.activeFilterCount;
    final sortActive = state.isSortActive;
    final categoryActive = state.selectedCategoryId != null;
    final selectedCatName = categoryActive
        ? (ref.watch(foodCategoriesProvider).response.data ?? [])
              .where((c) => c.id == state.selectedCategoryId)
              .map((c) => c.name)
              .firstOrNull
        : null;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
      ).copyWith(top: 10.h),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            // ── Filter ──
            _FilterChip(
              onTap: widget.onFilterTap,
              isActive: filterCount > 0,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    'assets/icons/home/Filter.svg',
                    colorFilter: filterCount > 0
                        ? const ColorFilter.mode(
                            AppColors.primary,
                            BlendMode.srcIn,
                          )
                        : null,
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    'Filter',
                    style: AppTextStyles.titleSmall.copyWith(
                      color: filterCount > 0
                          ? AppColors.primary
                          : AppColors.textHeading,
                    ),
                  ),
                  if (filterCount > 0) ...[
                    SizedBox(width: 4.w),
                    Container(
                      width: 18.w,
                      height: 18.w,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '$filterCount',
                        style: AppTextStyles.caption.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            SizedBox(width: 8.w),
            // ── Sort by ──
            _FilterChip(
              key: _sortKey,
              onTap: _showSortMenu,
              isActive: sortActive,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Sort by',
                    style: AppTextStyles.titleSmall.copyWith(
                      color: sortActive
                          ? AppColors.primary
                          : AppColors.textHeading,
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Icon(
                    _isSortOpen
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    size: 16.sp,
                    color: sortActive
                        ? AppColors.primary
                        : AppColors.textHeading,
                  ),
                ],
              ),
            ),
            SizedBox(width: 8.w),
            // ── Category ──
            _FilterChip(
              key: _categoryKey,
              onTap: _showCategoryMenu,
              isActive: categoryActive,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    selectedCatName ?? 'Category',
                    style: AppTextStyles.titleSmall.copyWith(
                      color: categoryActive
                          ? AppColors.primary
                          : AppColors.textHeading,
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Icon(
                    Icons.keyboard_arrow_down,
                    size: 16.sp,
                    color: categoryActive
                        ? AppColors.primary
                        : AppColors.textHeading,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final bool isActive;

  const _FilterChip({
    super.key,
    required this.child,
    this.onTap,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.h),
        decoration: ShapeDecoration(
          color: AppColors.inputBackground,
          shape: RoundedRectangleBorder(
            side: BorderSide(
              color: isActive ? AppColors.borderFocused : AppColors.border,
            ),
            borderRadius: BorderRadius.circular(70.r),
          ),
        ),
        child: child,
      ),
    );
  }
}
