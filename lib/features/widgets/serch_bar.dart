import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:labbaik/core/router/app_router.dart';
import 'package:labbaik/core/theme/theme.dart';

class SearchBarWidget extends StatelessWidget {
  final String hintText;
  final bool isBack;
  const SearchBarWidget({
    super.key,
    this.hintText = "Search for 'Gadgets'",
    this.isBack = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48.h,
      decoration: BoxDecoration(
        color: AppColors.inputBackground,
        borderRadius: BorderRadius.circular(30.r),
        border: Border.all(color: AppColors.border.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          if (isBack)
            IconButton(
              icon: Icon(Icons.chevron_left),
              onPressed: () {
                appRouter.pop();
              },
            ),

          if (!isBack) SizedBox(width: 20.w),
          Expanded(
            child: Text(
              hintText,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textHint,
              ),
            ),
          ),
          IconButton(
            icon: SvgPicture.asset('assets/icons/Search.svg'),
            onPressed: () {},
          ),

          Container(
            width: 1,
            height: 20.h,
            color: AppColors.textHint.withValues(alpha: 0.8),
          ),

          IconButton(
            icon: SvgPicture.asset('assets/icons/Mic.svg'),
            onPressed: () {},
          ),
          SizedBox(width: 20.w),
        ],
      ),
    );
  }
}
