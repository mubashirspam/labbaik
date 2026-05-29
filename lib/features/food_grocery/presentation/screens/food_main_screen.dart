import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:labbaik/features/food_grocery/presentation/providers/controller_function_provider.dart';
import 'package:labbaik/features/food_grocery/presentation/widgets/food_bottom_nav.dart';
import 'package:labbaik/features/orders/presentation/screens/orders_screen.dart';
import '../../../../core/theme/theme.dart';
import '../../../home/presentation/screens/screens.dart';
import '../../../home/presentation/widgets/home_appbar.dart';
import 're_orders_screen.dart';

class FoodMainScreen extends ConsumerWidget {
  final int tabIndex;

  const FoodMainScreen({super.key, this.tabIndex = 1});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(selectedFoodGroceryTabIndexProvider);
    final tabNotifier = ref.read(selectedFoodGroceryTabIndexProvider.notifier);

    ref.listen(selectedFoodGroceryTabIndexProvider, (previous, next) {
      if (previous != next) {
        tabNotifier.setTabIndex(next);
      }
    });

    if (tabIndex != 1 && selectedIndex != tabIndex) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        tabNotifier.setTabIndex(tabIndex);
      });
    }
    final appBar = appBars[selectedIndex];

    return PopScope(
      canPop: false,
      // onPopInvokedWithResult: (didPop, result) {
      //   if (!didPop && selectedIndex != 0) {
      //     tabNotifier.setTabIndex(0);
      //   }
      // },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: appBar,
        body: IndexedStack(
          index: selectedIndex,
          children: [
            const SizedBox.shrink(),
            const FoodHomeScreen(),
            const OrdersScreen(),
            const ReOrderScreen(),
          ],
        ),
        bottomNavigationBar: const FoodBottomNavBar(),
      ),
    );
  }
}

List<PreferredSizeWidget?> appBars = [
  null,
  const HomeAppbar(),
  const OtherAppbar(title: 'Orders'),
  const OtherAppbar(title: 'Reorder'),
];
