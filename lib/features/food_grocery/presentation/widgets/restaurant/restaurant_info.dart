import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theme/theme.dart';

class RestaurantInfo extends StatelessWidget {
  final String name;
  final double rating;
  final int reviewCount;
  final String deliveryTime;
  final List<String> cuisines;

  const RestaurantInfo({
    super.key,
    required this.name,
    required this.rating,
    required this.reviewCount,
    required this.deliveryTime,
    required this.cuisines,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          name,
          style: AppTextStyles.heading2,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 8.h),
        Row(
          children: [
            Icon(Icons.star, size: 16.r, color: Colors.amber),
            SizedBox(width: 4.w),
            Text(
              rating.toStringAsFixed(1),
              style: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.textHeading,
              ),
            ),
            SizedBox(width: 4.w),
            Text(
              '($reviewCount)',
              style: AppTextStyles.caption.copyWith(color: AppColors.textBody),
            ),
            SizedBox(width: 12.w),
            Container(
              width: 4.r,
              height: 4.r,
              decoration: BoxDecoration(
                color: AppColors.textBody,
                shape: BoxShape.circle,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                deliveryTime,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textBody,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        Text(
          cuisines.join(' • '),
          style: AppTextStyles.caption.copyWith(color: AppColors.textBody),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
