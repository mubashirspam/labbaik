import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/router/route_path.dart';
import '../../../../../core/theme/theme.dart';
import 'restaurant_location_bottom_sheet.dart';
import 'delivery_info_bottom_sheet.dart';

class RestaurantHeader extends StatelessWidget {
  const RestaurantHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.screenH).copyWith(top: 10.h),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20.r),
          bottomRight: Radius.circular(20.r),
        ),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.primary, AppColors.primaryLight],
        ),
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(15.r),
          border: Border.all(color: AppColors.border.withValues(alpha: 0.5)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.all(13.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () => context.push(RoutePath.restaurantInfo),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Burger Bunker',
                          style: AppTextStyles.heading2.copyWith(
                            fontSize: 20.sp,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Icon(
                          Icons.info_outline,
                          color: AppColors.error,
                          size: 18.r,
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () => context.push(RoutePath.restaurantReview),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 4.h,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(
                                0xFF5B8A22,
                              ), // Green from design
                              borderRadius: BorderRadius.circular(6.r),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  color: Colors.white,
                                  size: 14.r,
                                ),
                                SizedBox(width: 4.w),
                                Text(
                                  '3.6',
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          RestaurantLocationBottomSheet.show(
                            context,
                            restaurantName: 'Burger Bunker',
                            address: 'JF23+9XR, Muscat, Oman',
                          );
                        },
                        child: Row(
                          children: [
                            Text(
                              'JF23+9XR, Muscat, Oman',
                              style: AppTextStyles.bodyLarge.copyWith(
                                color: AppColors.textHeading,
                              ),
                            ),
                            Icon(
                              Icons.arrow_drop_down,
                              color: AppColors.textBody,
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '1.2k Ratings',
                        style: AppTextStyles.bodyLarge.copyWith(
                          color: AppColors.textHeading,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'South Indian | Sweets, Chinese',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textBody,
                    ),
                  ),
                ],
              ),
            ),
            Divider(height: 1, thickness: 1, color: AppColors.border),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: 14.h,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Delivery Time',
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.textBody,
                          fontWeight: FontWeight.w600,
                          fontSize: 11.sp,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        '20-30 mins',
                        style: AppTextStyles.bodyLarge.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.textHeading,
                        ),
                      ),
                    ],
                  ),
                  Container(width: 1, height: 35.h, color: AppColors.border),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Delivery Fee',
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.textBody,
                          fontWeight: FontWeight.w600,
                          fontSize: 11.sp,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Row(
                        children: [
                          SvgPicture.asset(
                            "assets/icons/omr.svg",
                            width: 20.w,
                            
                            colorFilter: ColorFilter.mode(
                              AppColors.textHeading,
                              BlendMode.srcIn,
                            ),
                          ),
                          Text(
                            ' 0.380',
                            style: AppTextStyles.bodyLarge.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppColors.textHeading,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Container(width: 1, height: 35.h, color: AppColors.border),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Delivered By',
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.textBody,
                          fontWeight: FontWeight.w600,
                          fontSize: 11.sp,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      GestureDetector(
                        onTap: () {
                          DeliveryInfoBottomSheet.show(context);
                        },
                        child: Row(
                          children: [
                            Text(
                              'LABBAIK',
                              style: AppTextStyles.bodyLarge.copyWith(
                                fontWeight: FontWeight.w700,
                                color: AppColors.error,
                              ),
                            ),
                            SizedBox(width: 4.w),
                            Icon(
                              Icons.info_outline,
                              color: AppColors.error,
                              size: 16.r,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.xs,
                vertical: 12.h,
              ),
              decoration: BoxDecoration(
                color: const Color(
                  0xFFF9EBEB,
                ), // Light pinkish color from design
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(15.r),
                  bottomRight: Radius.circular(15.r),
                ),
              ),
              child: Center(
                child: RichText(
                  text: TextSpan(
                    text: 'Genie ',
                    style: AppTextStyles.bodyLarge.copyWith(
                      color: AppColors.error,
                      fontWeight: FontWeight.w700,
                    ),
                    children: [
                      TextSpan(
                        text: 'Extra 10% off above OMR199 + Free Delivery',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.error,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
