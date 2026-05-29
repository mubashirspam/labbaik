import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:labbaik/core/theme/theme.dart';
import '../provider/main_provider.dart';

class BottomNavBar extends ConsumerWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(selectedMainTabIndexProvider);
    final tabNotifier = ref.read(selectedMainTabIndexProvider.notifier);
    return Padding(
      padding: EdgeInsets.only(top: 10.h),
      child: BottomNavigationBar(
        currentIndex:  selectedIndex,
        onTap: (index) => tabNotifier.setTabIndex(index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.background,
        elevation: 10.sp,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textBody.withValues(alpha: 0.6),
        selectedLabelStyle: AppTextStyles.caption.copyWith(
          fontSize: 12.sp,
          color: AppColors.textPrimary,
          height: 3,
        ),
        unselectedLabelStyle: AppTextStyles.caption.copyWith(
          fontSize: 12.sp,
          height: 3,
        ),
        items: _buildNavItems(),
      ),
    );
  }

  List<BottomNavigationBarItem> _buildNavItems() {
    return [
      BottomNavigationBarItem(
        icon: _NavIcon(assetPath: 'assets/icons/home/Home.svg', label: 'Home'),
        activeIcon: _NavIcon(
          assetPath: 'assets/icons/home/HomeA.svg',
          label: 'Home',
        ),
        label: 'Home',
      ),
      BottomNavigationBarItem(
        icon: _NavIcon(
          assetPath: 'assets/icons/home/Orders.svg',
          label: 'Orders',
        ),
        activeIcon: _NavIcon(
          assetPath: 'assets/icons/home/OrdersA.svg',
          label: 'Orders',
        ),
        label: 'Orders',
      ),
      BottomNavigationBarItem(
        icon: _NavIcon(
          assetPath: 'assets/icons/home/Offer.svg',
          label: 'Offers',
        ),
        activeIcon: _NavIcon(
          assetPath: 'assets/icons/home/OfferA.svg',
          label: 'Offers',
        ),
        label: 'Offers',
      ),
      BottomNavigationBarItem(
        icon: _NavIcon(
          assetPath: 'assets/icons/home/Wishlist.svg',
          label: 'Wishlist',
        ),
        activeIcon: _NavIcon(
          assetPath: 'assets/icons/home/WishlistA.svg',
          label: 'Wishlist',
        ),
        label: 'Wishlist',
      ),
    ];
  }
}

class _NavIcon extends StatelessWidget {
  final String assetPath;
  final String label;
  const _NavIcon({required this.assetPath, required this.label});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 22.w,
      child: SvgPicture.asset(assetPath, fit: BoxFit.contain),
    );
  }
}
