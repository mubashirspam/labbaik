import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/theme/theme.dart';

class MenuDetailsInfo extends StatelessWidget {
  final String title;
  final String description;
  final bool isVeg;
  final bool isBestSeller;

  const MenuDetailsInfo({
    super.key,
    required this.title,
    required this.description,
    required this.isVeg,
    this.isBestSeller = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.screenH,
        vertical: 16.h,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Veg/Non-Veg icon
              Container(
                width: 16.r,
                height: 16.r,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: isVeg ? const Color(0xFF5B8A22) : AppColors.error,
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: Center(
                  child: Container(
                    width: 8.r,
                    height: 8.r,
                    decoration: BoxDecoration(
                      color: isVeg ? const Color(0xFF5B8A22) : AppColors.error,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8.w),

              if (isBestSeller) ...[
                SvgPicture.asset('assets/icons/food/Star.svg'),
                SizedBox(width: 4.w),
                Text(
                  'BEST SELLER',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.error,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ],
          ),

          SizedBox(height: 12.h),

          // Title
          Text(
            title,
            style: AppTextStyles.heading3.copyWith(fontWeight: FontWeight.w700),
          ),

          SizedBox(height: 12.h),

          // Description
          Text(description, style: AppTextStyles.bodyMedium),
        ],
      ),
    );
  }
}
