import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/theme.dart';
import '../widgets/menu/menu_details_header.dart';
import '../widgets/menu/menu_details_info.dart';
import '../widgets/menu/menu_addons_section.dart';
import '../widgets/menu/menu_bottom_bar.dart';

class MenuDetailsScreen extends StatelessWidget {
  final String menuId;
  const MenuDetailsScreen({super.key, required this.menuId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          const MenuDetailsHeader(
            imageUrl:
                'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=800',
          ),
          SliverToBoxAdapter(
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24.w),
                  topRight: Radius.circular(24.w),
                ),
              ),
              child: Column(
                children: [
                  const MenuDetailsInfo(
                    title: 'Burger Pizza - Veg Classic',
                    description:
                        'Savor the taste of our delicious chicken meals, made with fresh ingredients and bold spices. Whether it’s juicy grilled, crispy fried, or rich curry, each bite delivers mouth-watering flavor and perfect satisfaction..',
                    isVeg: true,
                    isBestSeller: true,
                  ),
                  const MenuAddonsSection(),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: MenuBottomBar(price: '54.500'),
    );
  }
}
