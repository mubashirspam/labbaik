import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/theme/theme.dart';

class DeliveryInfoBottomSheet extends StatelessWidget {
  const DeliveryInfoBottomSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const DeliveryInfoBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        // Main Bottom Sheet Content
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24.r),
              topRight: Radius.circular(24.r),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24.h),

              // Delivery Scooter Image
              Center(
                child: Image.asset(
                  'assets/images/delivery.png',
                  height: 140.h,
                  fit: BoxFit.contain,
                ),
              ),

              SizedBox(height: 16.h),

              // Title
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Row(
                  children: [
                    Text(
                      'Delivered By ',
                      style: AppTextStyles.heading2.copyWith(
                        fontSize: 22.sp,
                        color: AppColors.textHeading,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'Labbaik',
                      style: AppTextStyles.heading2.copyWith(
                        fontSize: 22.sp,
                        color: AppColors.error,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 12.h),

              // Introductory Text
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Text(
                  'We always want to deliver the best experience for you. This restarunt uses labbaik riders to deliver your food which means,',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textBody,
                    height: 1.4,
                  ),
                ),
              ),

              SizedBox(height: 24.h),

              // Features Box
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: AppColors.border.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Column(
                    children: [
                      // Item 1: Map
                      _buildFeatureItem(
                        iconPath: 'assets/icons/food/Map.svg',
                        title: 'Track your order with constant live updates',
                        description:
                            'When you place your order we can show you where it is in Real-Time',
                      ),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Divider(
                          height: 1,
                          thickness: 1,
                          color: AppColors.border.withValues(alpha: 0.5),
                        ),
                      ),

                      // Item 2: Timer
                      _buildFeatureItem(
                        iconPath: 'assets/icons/food/Timer.svg',
                        title: 'On-Time Delivery',
                        description:
                            'When you place your order, we can show you what time it will arrive',
                      ),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Divider(
                          height: 1,
                          thickness: 1,
                          color: AppColors.border.withValues(alpha: 0.5),
                        ),
                      ),

                      // Item 3: ContactUs
                      _buildFeatureItem(
                        iconPath: 'assets/icons/food/ContactUs.svg',
                        title: 'Our Labbaik Chat agents are here for you',
                        description:
                            'If something goes wrong with your order, we can assist you',
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 24.h),
              // Bottom Indicator Line
              Center(
                child: Container(
                  width: 60.w,
                  height: 4.h,
                  margin: EdgeInsets.only(bottom: 24.h),
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(100.r),
                  ),
                ),
              ),
            ],
          ),
        ),

        // Floating Close Button positioned above the bottom sheet
        Positioned(
          top: -60.h,
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: EdgeInsets.all(12.r),
              decoration: BoxDecoration(
                color: const Color(0xFF333333),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(Icons.close, color: Colors.white, size: 24.r),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFeatureItem({
    required String iconPath,
    required String title,
    required String description,
  }) {
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset(
            iconPath,
            width: 24.r,
            height: 24.r,
            colorFilter: const ColorFilter.mode(
              AppColors.error, // Red icon from design
              BlendMode.srcIn,
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textHeading,
                    height: 1.3,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  description,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textBody,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
