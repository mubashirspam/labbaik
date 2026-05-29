import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:labbaik/core/theme/theme.dart';

class RewardsSectionWidget extends StatelessWidget {
  const RewardsSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Rewards and Offers', style: AppTextStyles.titleMedium),
            GestureDetector(
              onTap: () {},
              child: Text(
                'View All',
                style: AppTextStyles.bodyLarge.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        const _CouponCard(
          discountPercent: 50,
          title: '50% Off',
          subtitle: 'Welcome offer on your first order',
          code: 'TRYFIRST',
          fine: 'Use code TRYFIRST & get 50% off on first booking. Valid until Dec 31, 2025',
        ),
      ],
    );
  }
}

// ── Coupon Card ──────────────────────────────────────────────────────────────

class _CouponCard extends StatelessWidget {
  final int discountPercent;
  final String title;
  final String subtitle;
  final String code;
  final String fine;

  const _CouponCard({
    required this.discountPercent,
    required this.title,
    required this.subtitle,
    required this.code,
    required this.fine,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120.h,
      decoration: BoxDecoration(
        color: AppColors.inputBackground,
        borderRadius: BorderRadius.circular(8.r),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          // Left gradient banner with rotated text
          SizedBox(
            width: 44.w,
            child: Stack(
              fit: StackFit.expand,
              children: [
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFFE46426), Color(0xFFE42626)],
                    ),
                  ),
                ),
                Center(
                  child: RotatedBox(
                    quarterTurns: 3,
                    child: Text(
                      '$discountPercent% OFF',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 12.sp,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Main content
          Expanded(
            child: Padding(
              padding: EdgeInsets.fromLTRB(12.w, 10.h, 12.w, 10.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(title, style: AppTextStyles.titleMedium),
                            SizedBox(height: 2.h),
                            Text(
                              subtitle,
                              style: AppTextStyles.bodySmall,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Icon(
                        Icons.card_giftcard_outlined,
                        size: 32.r,
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                  Divider(
                    color: AppColors.divider,
                    height: 1,
                    thickness: 1,
                  ),
                  Text(
                    fine,
                    style: AppTextStyles.caption.copyWith(height: 1.4),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
