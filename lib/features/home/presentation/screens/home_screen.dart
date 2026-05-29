import 'package:flutter/material.dart';
import 'package:labbaik/core/theme/theme.dart';

import '../widgets/widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
        child: Column(
          // spacing: AppSpacing.contentSpacing,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SearchBarWidget(),
            const AdBannerWidget(),
            spacer,
            const ServiceGridWidget(),
            spacer,
            const RewardsSectionWidget(),
          ],
        ),
      ),
    );
  }
}

final SizedBox spacer = SizedBox(height: AppSpacing.screenBottom);
