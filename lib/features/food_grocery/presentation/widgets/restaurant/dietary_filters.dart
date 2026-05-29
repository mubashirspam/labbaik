import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theme/theme.dart';

class DietaryFilters extends StatefulWidget {
  const DietaryFilters({super.key});

  @override
  State<DietaryFilters> createState() => _DietaryFiltersState();
}

class _DietaryFiltersState extends State<DietaryFilters> {
  bool _isVegSelected = false;
  bool _isNonVegSelected = true; // Selected in the design

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.background,
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.screenH,
          vertical: 10.h,
        ).copyWith(top: AppSpacing.screenH),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          children: [
            _FilterChip(
              label: 'Pure Veg',
              isSelected: _isVegSelected,
              isVeg: true,
              onTap: () {
                setState(() {
                  _isVegSelected = !_isVegSelected;
                });
              },
            ),
            SizedBox(width: 12.w),
            _FilterChip(
              label: 'Non Veg',
              isSelected: _isNonVegSelected,
              isVeg: false,
              showCloseIcon: true,
              onTap: () {
                setState(() {
                  _isNonVegSelected = !_isNonVegSelected;
                });
              },
            ),
            SizedBox(width: 12.w),
            _FilterChip(label: 'Ratings', isSelected: false, onTap: () {}),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final bool? isVeg;
  final bool showCloseIcon;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    this.isVeg,
    this.showCloseIcon = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.error.withValues(alpha: 0.1)
              : AppColors.background,
          borderRadius: BorderRadius.circular(100.r),
          border: Border.all(
            color: isSelected ? AppColors.error : AppColors.border,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isVeg != null) ...[
              Container(
                width: 12.r,
                height: 12.r,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: isVeg! ? const Color(0xFF5B8A22) : AppColors.error,
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(2.r),
                ),
                child: Center(
                  child: Container(
                    width: 6.r,
                    height: 6.r,
                    decoration: BoxDecoration(
                      color: isVeg! ? const Color(0xFF5B8A22) : AppColors.error,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8.w),
            ],
            Text(
              label,
              style: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
                color: isSelected ? AppColors.error : AppColors.textHeading,
              ),
            ),
            if (isSelected && showCloseIcon) ...[
              SizedBox(width: 8.w),
              Icon(Icons.close, size: 16.r, color: AppColors.error),
            ],
          ],
        ),
      ),
    );
  }
}
