import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/theme/theme.dart';

// ─── Sort option enum ─────────────────────────────────────────────────────────

enum ReviewSortOption {
  relevance('Relevance (Default)'),
  recentTime('Posted Time (Recent)'),
  verifiedUsers('Verified User/Restaurants'),
  ratingLowToHigh('Ratings: Low to High'),
  ratingHighToLow('Ratings: High to Low');

  final String label;
  const ReviewSortOption(this.label);
}

// ─── Filter bar ───────────────────────────────────────────────────────────────

class ReviewFilterBar extends StatelessWidget {
  final ReviewSortOption selectedSort;
  final bool sortDropdownVisible;
  final bool verifiedOnly;
  final GlobalKey? sortButtonKey;
  final VoidCallback onFilterTap;
  final VoidCallback onSortTap;
  final VoidCallback onVerifiedToggle;

  const ReviewFilterBar({
    super.key,
    required this.selectedSort,
    required this.sortDropdownVisible,
    required this.verifiedOnly,
    this.sortButtonKey,
    required this.onFilterTap,
    required this.onSortTap,
    required this.onVerifiedToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
      child: Row(
        spacing: 10.w,
        children: [
          Expanded(
            child: _FilterChipButton(label: 'Filter', onTap: onFilterTap),
          ),

          Expanded(
            child: _DropdownChipButton(
              key: sortButtonKey,
              label: 'Sort by',
              isActive: sortDropdownVisible,
              onTap: onSortTap,
            ),
          ),

          Expanded(
            child: _DropdownChipButton(
              label: 'Verified',
              isActive: verifiedOnly,
              onTap: onVerifiedToggle,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Filter chip (with leading icon) ─────────────────────────────────────────

class _FilterChipButton extends StatelessWidget {
  final String label;

  final VoidCallback onTap;

  const _FilterChipButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 36.h,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        decoration: BoxDecoration(
          color: AppColors.inputBackground,
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: .center,
          crossAxisAlignment: .center,
          spacing: 3.w,
          children: [
            SvgPicture.asset("assets/icons/home/Filter.svg"),
            SizedBox(width: 6.w),
            Text(
              label,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textHeading,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Dropdown chip (with trailing chevron) ────────────────────────────────────

class _DropdownChipButton extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _DropdownChipButton({
    super.key,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 36.h,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        decoration: BoxDecoration(
          color: AppColors.inputBackground,
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(
            color: isActive ? AppColors.primary : AppColors.border,
            width: isActive ? 1.5 : 1.0,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: .center,
          mainAxisAlignment: .center,
          children: [
            Text(
              label,
              style: AppTextStyles.bodyMedium.copyWith(
                color: isActive ? AppColors.primary : AppColors.textHeading,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
            // SizedBox(width: 6.w),
            Icon(
              Icons.arrow_drop_down,
              size: 24.r,

              color: isActive ? AppColors.primary : AppColors.textBody,
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Sort dropdown card ───────────────────────────────────────────────────────

class ReviewSortDropdown extends StatelessWidget {
  final ReviewSortOption selected;
  final ValueChanged<ReviewSortOption> onSelect;

  const ReviewSortDropdown({
    super.key,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 272.w,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor,
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: ReviewSortOption.values.asMap().entries.map((entry) {
          final isLast = entry.key == ReviewSortOption.values.length - 1;
          return Column(
            children: [
              _SortOptionRow(
                option: entry.value,
                isSelected: selected == entry.value,
                onTap: () => onSelect(entry.value),
              ),
              if (!isLast)
                Divider(
                  height: 10.w,
                  thickness: 10.w,

                  color: AppColors.inputBackground,
                ),
            ],
          );
        }).toList(),
      ),
    );
  }
}

class _SortOptionRow extends StatelessWidget {
  final ReviewSortOption option;
  final bool isSelected;
  final VoidCallback onTap;

  const _SortOptionRow({
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        child: Row(
          children: [
            Expanded(
              child: Text(
                option.label,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: isSelected
                      ? AppColors.textHeading
                      : AppColors.textBody,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Container(
              width: 17.r,
              height: 17.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.border,
                  width: isSelected ? 0 : 1.5,
                ),
                color: isSelected ? AppColors.primary : Colors.transparent,
              ),
              child: isSelected
                  ? Icon(Icons.circle, color: Colors.white, size: 8.r)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
