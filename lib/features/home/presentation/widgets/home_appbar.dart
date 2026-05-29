import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:labbaik/core/theme/theme.dart';
import '../../../../core/router/route_path.dart';

class HomeAppbar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppbar({super.key});

  @override
  Size get preferredSize => Size.fromHeight(70.h);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      leadingWidth: 0,
      leading: SizedBox.shrink(),
      title: Padding(
        padding: EdgeInsets.only(top: 10.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12.w,
          children: [
            InkWell(
              onTap: () => context.push(RoutePath.profile),
              child: CircleAvatar(
                radius: 20.r,
                backgroundColor: AppColors.primary,
                child: Icon(Icons.person, color: Colors.white, size: 24.r),
              ),
            ),
            Expanded(
              child: SizedBox(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  spacing: 6.w,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: .start,
                      crossAxisAlignment: .center,
                      spacing: 5.w,
                      children: [
                        Text(
                          'Location',
                          style: AppTextStyles.bodyLarge.copyWith(height: 0),
                        ),
                        SvgPicture.asset(
                          'assets/icons/home/DownArrow.svg',
                          width: 10.r,
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: .start,
                      crossAxisAlignment: .end,
                      children: [
                        SvgPicture.asset(
                          'assets/icons/home/Navigation.svg',
                          width: 14.r,
                          height: 14.r,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          'Home, B101, Musca.',
                          style: AppTextStyles.titleSmall.copyWith(height: 0),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.screenH,
          ).copyWith(top: 10.w),
          child: Image.asset('assets/icons/Genie.png', width: 80.w),
        ),
      ],
    );
  }
}

class OtherAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const OtherAppbar({super.key, required this.title});

  @override
  Size get preferredSize => Size.fromHeight(70.h);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      leadingWidth: 0,
      leading: SizedBox.shrink(),
      title: Text(title),
    );
  }
}
