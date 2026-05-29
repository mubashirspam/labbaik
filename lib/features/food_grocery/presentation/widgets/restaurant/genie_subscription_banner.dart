import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theme/theme.dart';

class GenieSubscriptionBanner extends StatelessWidget {
  const GenieSubscriptionBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: .all(AppSpacing.screenH),
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 12.h),
      decoration: BoxDecoration(
        color: const Color(0xFFF9EBEB), // Light pinkish background
        borderRadius: BorderRadius.circular(100.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.notifications_active, color: AppColors.error, size: 18.r),
          SizedBox(width: 8.w),
          Text(
            'Active Genie Subscription',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.error,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
