import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/theme/theme.dart';

class RestaurantLocationBottomSheet extends StatelessWidget {
  final String restaurantName;
  final String address;

  const RestaurantLocationBottomSheet({
    super.key,
    required this.restaurantName,
    required this.address,
  });

  static Future<void> show(
    BuildContext context, {
    required String restaurantName,
    required String address,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => RestaurantLocationBottomSheet(
        restaurantName: restaurantName,
        address: address,
      ),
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

              // Current Outlet Section
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Text(
                  'Current Outlet',
                  style: AppTextStyles.heading2.copyWith(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              SizedBox(height: 16.h),

              _buildOutletItem(
                address: address,
                rating: '3.6',
                time: '20-30 mins',
                isActive: true,
              ),

              Divider(
                height: 1,
                thickness: 1,
                color: AppColors.border.withValues(alpha: 0.5),
              ),

              SizedBox(height: 16.h),

              // Other Outlets Section
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Text(
                  'Other Outlets Around You',
                  style: AppTextStyles.heading2.copyWith(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              SizedBox(height: 16.h),

              _buildOutletItem(
                address: 'The St Regis, Resort 130, Oman',
                rating: '4.1',
                time: '35-45 mins',
                isActive: false,
              ),

              Divider(
                height: 1,
                thickness: 1,
                color: AppColors.border.withValues(alpha: 0.5),
              ),

              _buildOutletItem(
                address: 'Way 3517, PB 525, Zawavi Masjid, 133, Oman',
                rating: '2.8',
                time: '65-75 mins',
                isActive: false,
              ),

              Divider(
                height: 1,
                thickness: 1,
                color: AppColors.border.withValues(alpha: 0.5),
              ),

              _buildOutletItem(
                address: 'Building No. 7095, Al Gubra. Way No. 4293. 113, Oman',
                rating: '5.0',
                time: '70-80 mins',
                isActive: false,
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

  Widget _buildOutletItem({
    required String address,
    required String rating,
    required String time,
    required bool isActive,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Direction Icon
          Container(
            width: 40.r,
            height: 40.r,
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(
                color: isActive ? AppColors.error : AppColors.border,
                width: 1.5,
              ),
            ),
            child: Center(
              child: SvgPicture.asset(
                'assets/icons/home/Navigation.svg',
                colorFilter: ColorFilter.mode(
                  isActive ? AppColors.error : AppColors.textHeading,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),

          SizedBox(width: 16.w),

          // Address, Rating, Time
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  address,
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isActive ? AppColors.error : AppColors.textHeading,
                  ),
                ),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    // Rating Badge
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 6.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF5B8A22), // Green from design
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.star, color: Colors.white, size: 12.r),
                          SizedBox(width: 4.w),
                          Text(
                            rating,
                            style: AppTextStyles.caption.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8.w),
                    // Delivery Time
                    Text(
                      time,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textHeading.withValues(
                          alpha: 0.6,
                        ), // Matched greyish text from design
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(width: 8.w),

          // Chevron Right Icon
          Icon(Icons.chevron_right, color: AppColors.textHeading, size: 24.r),
        ],
      ),
    );
  }
}
