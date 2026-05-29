import 'package:flutter_riverpod/flutter_riverpod.dart';

class FoodGroceryTabIndexNotifier extends Notifier<int> {
  @override
  int build() => 1;

  void setTabIndex(int index) {
    state = index.clamp(0, 3);
  }

  void resetToHome() {
    state = 1;
  }
}

final selectedFoodGroceryTabIndexProvider = NotifierProvider<FoodGroceryTabIndexNotifier, int>(
  FoodGroceryTabIndexNotifier.new,
);
