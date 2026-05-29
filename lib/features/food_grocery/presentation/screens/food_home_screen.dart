import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:labbaik/core/theme/theme.dart';
import 'package:labbaik/features/home/presentation/widgets/ad_slider.dart';
import 'package:labbaik/features/widgets/serch_bar.dart';
import '../widgets/widgets.dart';

class FoodHomeScreen extends ConsumerWidget {
  const FoodHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          spacing: AppSpacing.md,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
              child: SearchBarWidget(),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
              child: AdBannerWidget(),
            ),

            const CategoryTabs(),

            const TopRestaurantsSection(),

            const WhatYourMindSection(),

            AdBannerWidget(),

            const MoreOnLabbaikSection(),

            FilterSortSection(
              onFilterTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) => const FilterBottomSheet(),
                );
              },
            ),
            const RestaurantsListSection(),
          ],
        ),
      ),
    );
  }
}
