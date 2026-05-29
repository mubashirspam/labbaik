import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:labbaik/features/offers/presentation/screens/screens.dart';
import 'package:labbaik/features/orders/presentation/screens/orders_screen.dart';
import 'package:labbaik/features/wishlist/presentation/screens/screens.dart';
import '../../../../core/theme/theme.dart';
import '../../../home/presentation/screens/screens.dart';
import '../../../home/presentation/widgets/home_appbar.dart';
import '../provider/main_provider.dart';
import '../widgets/widgets.dart';

class MainScreen extends ConsumerWidget {
  final int tabIndex;

  const MainScreen({super.key, this.tabIndex = 0});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(selectedMainTabIndexProvider);
    final tabNotifier = ref.read(selectedMainTabIndexProvider.notifier);

    ref.listen(selectedMainTabIndexProvider, (previous, next) {
      if (previous != next) {
        tabNotifier.setTabIndex(next);
      }
    });

    if (tabIndex != 0 && selectedIndex != tabIndex) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        tabNotifier.setTabIndex(tabIndex);
      });
    }
    final appBar = selectedIndex == 0 ? const HomeAppbar() : null;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: appBar,
      body: IndexedStack(
        index: selectedIndex,
        children: const [
          HomeScreen(),
          OrdersScreen(),
          OffersScreen(),
          WishlistScreen(),
          FoodHomeScreen(),
        ],
      ),
      bottomNavigationBar: const BottomNavBar(),
    );
  }
}
