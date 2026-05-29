import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:labbaik/core/theme/theme.dart';

class FloatingMenuButton extends StatelessWidget {
  const FloatingMenuButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      backgroundColor: AppColors.textHeading,
      elevation: 0,
      shape: const CircleBorder(),

      onPressed: () {
        // showDialog(
        //   context: context,
        //   barrierColor: Colors.black54,
        //   builder: (context) {
        //     return Dialog(
        //       backgroundColor: Colors.transparent,
        //       insetPadding: EdgeInsets.zero,
        //       child: Align(
        //         alignment: Alignment.bottomRight,
        //         child: TweenAnimationBuilder<double>(
        //           tween: Tween(begin: 1.0, end: 0.0),
        //           duration: const Duration(milliseconds: 300),
        //           curve: Curves.easeOut,
        //           builder: (context, value, child) {
        //             return Transform.translate(
        //               offset: Offset(value * 300.w, 0),
        //               child: child,
        //             );
        //           },
        //           child: Container(
        //             width: 300.w,
        //             height: MediaQuery.of(context).size.height * 0.6,
        //             margin: EdgeInsets.only(right: 16.w, bottom: 16.h),
        //             decoration: BoxDecoration(
        //               color: const Color(0xFF121212),
        //               borderRadius: BorderRadius.circular(20.r),
        //             ),
        //             child: Column(
        //               children: [
        //                 Padding(
        //                   padding: EdgeInsets.all(16.r),
        //                   child: Row(
        //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //                     children: [
        //                       Text(
        //                         'Items starting at OMR0.59',
        //                         style: AppTextStyles.titleLarge.copyWith(
        //                           color: Colors.white,
        //                         ),
        //                       ),
        //                       Container(
        //                         padding: EdgeInsets.symmetric(
        //                           horizontal: 12.w,
        //                           vertical: 4.h,
        //                         ),
        //                         decoration: BoxDecoration(
        //                           color: AppColors.primary,
        //                           borderRadius: BorderRadius.circular(12.r),
        //                         ),
        //                         child: Text(
        //                           '34',
        //                           style: AppTextStyles.bodyMedium.copyWith(
        //                             color: Colors.white,
        //                             fontWeight: FontWeight.bold,
        //                           ),
        //                         ),
        //                       ),
        //                     ],
        //                   ),
        //                 ),
        //                 Expanded(
        //                   child: ListView(
        //                     padding: EdgeInsets.symmetric(horizontal: 16.w),
        //                     children: [
        //                       _buildMenuItem('Buy 1 Get 1 Free', '2'),
        //                       _buildMenuItem('Recommended', '20'),
        //                       _buildMenuItem('Combo Offers', '5'),
        //                       _buildMenuItem('Burger - Dakhni Style', '23'),
        //                       _buildMenuItem('Party Combo', '9'),
        //                       _buildMenuItem('Starters', '40'),
        //                       _buildMenuItem('ROZ Shawarma & Rolls', '15'),
        //                       _buildMenuItem('Deserts & Beverages', '14'),
        //                       _buildMenuItem('Large Order', '1'),
        //                     ],
        //                   ),
        //                 ),
        //               ],
        //             ),
        //           ),
        //         ),
        //       ),
        //     );
        //   },
        // );
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            'assets/icons/home/Menu.svg',
            width: 20.w,
            height: 20.h,
          ),
          SizedBox(height: 4.h),
          Text(
            'MENU',
            style: AppTextStyles.caption.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(String title, String count) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: AppTextStyles.bodyMedium.copyWith(color: Colors.white),
          ),
          Text(
            count,
            style: AppTextStyles.bodyMedium.copyWith(color: Colors.grey[400]),
          ),
        ],
      ),
    );
  }
}
