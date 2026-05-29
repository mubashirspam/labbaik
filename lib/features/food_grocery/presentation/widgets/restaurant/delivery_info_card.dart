import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/theme/theme.dart';

class DeliveryInfoCard extends StatelessWidget {
  final int deliveryCharge;
  final double minimumOrderValue;
  final bool hasFreeDelivery;

  const DeliveryInfoCard({
    super.key,
    required this.deliveryCharge,
    required this.minimumOrderValue,
    this.hasFreeDelivery = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.inputBackground,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.border.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: SvgPicture.asset(
              'assets/icons/food/scooter.svg',
              width: 24.r,
              height: 24.r,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hasFreeDelivery ? 'Free Delivery' : 'Delivery Fee',
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textHeading,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  hasFreeDelivery
                      ? 'On orders above OMR ${minimumOrderValue.toStringAsFixed(2)}'
                      : 'OMR ${deliveryCharge.toStringAsFixed(2)}',
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.textBody,
                  ),
                ),
              ],
            ),
          ),
          if (hasFreeDelivery)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: AppColors.success.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(4.r),
              ),
              child: Text(
                'FREE',
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.success,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
