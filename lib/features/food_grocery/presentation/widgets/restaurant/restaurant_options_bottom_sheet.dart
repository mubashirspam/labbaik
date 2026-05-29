import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theme/theme.dart';

class RestaurantOptionsBottomSheet extends StatelessWidget {
  final String restaurantName;

  const RestaurantOptionsBottomSheet({super.key, required this.restaurantName});

  static Future<void> show(
    BuildContext context, {
    required String restaurantName,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) =>
          RestaurantOptionsBottomSheet(restaurantName: restaurantName),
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
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Text(
                  restaurantName,
                  style: AppTextStyles.heading2.copyWith(fontSize: 22.sp),
                ),
              ),
              SizedBox(height: 20.h),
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
                      _buildOptionTile(
                        iconPath:
                            'assets/icons/food/Share.svg', // Assuming this exists, fallback to icon if not
                        fallbackIcon: Icons.share_outlined,
                        title: 'Share this restaurants',
                        onTap: () {
                          Navigator.pop(context);
                          // Handle share
                        },
                      ),
                      Divider(
                        height: 1,
                        thickness: 1,
                        color: AppColors.border.withValues(alpha: 0.5),
                      ),
                      _buildOptionTile(
                        iconPath: 'assets/icons/food/Hide.svg',
                        fallbackIcon: Icons.visibility_off_outlined,
                        title: 'Hide this restaurants',
                        onTap: () {
                          Navigator.pop(context);
                          // Handle hide
                        },
                      ),
                      Divider(
                        height: 1,
                        thickness: 1,
                        color: AppColors.border.withValues(alpha: 0.5),
                      ),
                      _buildOptionTile(
                        iconPath: 'assets/icons/food/Report.svg',
                        fallbackIcon: Icons.feedback_outlined,
                        title: 'Report Fraud or Bad practices',
                        onTap: () {
                          Navigator.pop(context);
                          // Handle report
                        },
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          left: 16.w,
                          right: 16.w,
                          bottom: 16.h,
                        ),
                        child: Text(
                          'Menu items, prices, photos and description are set directly by the restaurant in case you see any incorrect information please report it to us.',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.textBody,
                            height: 1.5,
                          ),
                        ),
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

  Widget _buildOptionTile({
    required String iconPath,
    required IconData fallbackIcon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Row(
          children: [
            // Try to use SVG if it exists, otherwise fallback to Icon
            Builder(
              builder: (context) {
                // Since we can't reliably check asset existence synchronously,
                // we'll just use the Icon widget for now based on the design
                return Icon(
                  fallbackIcon,
                  color: AppColors.textHeading,
                  size: 22.r,
                );
              },
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textHeading,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
