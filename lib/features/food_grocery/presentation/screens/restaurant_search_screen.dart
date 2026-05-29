import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:labbaik/core/theme/theme.dart';
import 'package:labbaik/features/widgets/serch_bar.dart';

import '../widgets/widgets.dart';

class RestaurantSearchScreen extends StatelessWidget {
  const RestaurantSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 0,
        leading: SizedBox.shrink(),
        title: SearchBarWidget(isBack: true, hintText: "Search"),
        backgroundColor: AppColors.background,
        actions: [
          IconButton(
            icon: SvgPicture.asset("assets/icons/food/AddContact.svg"),
            style: IconButton.styleFrom(
              fixedSize: Size(55.w, 55.w),
              backgroundColor: AppColors.inputBackground,
              side: BorderSide(color: AppColors.border),
            ),
            onPressed: () {},
          ),
          SizedBox(width: AppSpacing.screenH),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const DietaryFilters(),
              const TopPicksSection(),
              const RestaurantCategoryTabs(),
              MenuGridSection(),
              SizedBox(height: 100.h),
            ],
          ),
        ),
      ),
    );
  }
}
