import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:labbaik/core/router/route_path.dart';
import 'package:labbaik/core/theme/theme.dart';
import '../../../main/presentation/provider/main_provider.dart';
import '../providers/controller_function_provider.dart';

class FoodBottomNavBar extends ConsumerWidget {
  const FoodBottomNavBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(selectedFoodGroceryTabIndexProvider);
    final tabNotifier = ref.read(selectedFoodGroceryTabIndexProvider.notifier);

    return Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64.h,
          child: Row(
            children: [
              // Home tab — navigates back to main dashboard
              _NavItem(
                assetPath: 'assets/icons/home/Home.svg',
                activeAssetPath: 'assets/icons/home/HomeA.svg',
                label: 'Home',
                isSelected: false,
                onTap: () {
                  ref.read(selectedMainTabIndexProvider.notifier).setTabIndex(0);
                  context.go(RoutePath.dashboard(0));
                },
                flex: 2,
              ),

              // Vertical divider
              Padding(
                padding: EdgeInsets.symmetric(vertical: 14.h),
                child: VerticalDivider(
                  width: 1.w,
                  thickness: 1,
                  color: AppColors.textBody.withValues(alpha: 0.15),
                ),
              ),

              // Store
              _NavItem(
                assetPath: 'assets/icons/home/Store.svg',
                activeAssetPath: 'assets/icons/home/StoreA.svg',
                label: 'Store',
                isSelected: selectedIndex == 1,
                onTap: () => tabNotifier.setTabIndex(1),
                flex: 3,
              ),

              // Orders
              _NavItem(
                assetPath: 'assets/icons/home/Orders.svg',
                activeAssetPath: 'assets/icons/home/OrdersA.svg',
                label: 'Orders',
                isSelected: selectedIndex == 2,
                onTap: () => tabNotifier.setTabIndex(2),
                flex: 3,
              ),

              // Account
              _NavItem(
                assetPath: 'assets/icons/home/Reorder.svg',
                activeAssetPath: 'assets/icons/home/ReorderA.svg',
                label: 'Reorder',
                isSelected: selectedIndex == 3,
                onTap: () => tabNotifier.setTabIndex(3),
                flex: 3,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String assetPath;
  final String activeAssetPath;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final int flex;

  const _NavItem({
    required this.assetPath,
    required this.activeAssetPath,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.flex = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 22.w,
              child: SvgPicture.asset(
                isSelected ? activeAssetPath : assetPath,
                fit: BoxFit.contain,
                colorFilter: isSelected
                    ? ColorFilter.mode(AppColors.primary, BlendMode.srcIn)
                    : ColorFilter.mode(
                        AppColors.textBody.withValues(alpha: 0.6),
                        BlendMode.srcIn,
                      ),
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              label,
              style: AppTextStyles.caption.copyWith(
                fontSize: 10.sp,
                color: isSelected
                    ? AppColors.primary
                    : AppColors.textBody.withValues(alpha: 0.6),
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
