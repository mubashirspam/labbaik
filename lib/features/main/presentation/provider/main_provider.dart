import 'package:flutter_riverpod/flutter_riverpod.dart';

class MainTabIndexNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void setTabIndex(int index) {
    state = index.clamp(0, 3);
  }

  void resetToHome() {
    state = 0;
  }
}

final selectedMainTabIndexProvider = NotifierProvider<MainTabIndexNotifier, int>(
  MainTabIndexNotifier.new,
);
