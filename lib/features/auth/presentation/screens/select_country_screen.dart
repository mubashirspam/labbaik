import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:labbaik/core/theme/theme.dart';
import 'package:labbaik/core/widgets/app_text_field.dart';
import 'package:labbaik/features/auth/presentation/providers/profile_provider.dart';

import '../../domain/entities/country.dart';

class SelectCountryScreen extends ConsumerStatefulWidget {
  const SelectCountryScreen({super.key});

  @override
  ConsumerState<SelectCountryScreen> createState() =>
      _SelectCountryScreenState();
}

class _SelectCountryScreenState extends ConsumerState<SelectCountryScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    ref.read(profileNotifierProvider.notifier).search(query);
  }

  @override
  Widget build(BuildContext context) {
    final filteredCountries = ref.watch(profileNotifierProvider).allCountries;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: SvgPicture.asset("assets/icons/Back.svg"),
          onPressed: () => context.pop(),
        ),
      ),
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
              child: _SearchBar(
                controller: _searchController,
                onChanged: _onSearchChanged,
              ),
            ),
            SizedBox(height: 24.h),
            Expanded(
              child: filteredCountries != null && filteredCountries.isNotEmpty
                  ? ListView.separated(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.screenH,
                      ),
                      itemCount: filteredCountries.length,
                      separatorBuilder: (_, _) =>
                          const Divider(height: 1, color: AppColors.divider),
                      itemBuilder: (context, index) {
                        final country = filteredCountries[index];
                        return CountryItem(
                          country: country,
                          onTap: () => context.pop(country),
                        );
                      },
                    )
                  : const Center(child: Text('No countries found')),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const _SearchBar({required this.controller, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      prefxIcon: Padding(
        padding: EdgeInsets.only(left: 25.w, right: 15.w),
        child: SvgPicture.asset(
          'assets/icons/Search.svg',
          width: 18.w,
          height: 18.w,
        ),
      ),
      controller: controller,
      hint: 'Search',
      onChanged: onChanged,
    );
  }
}

class CountryItem extends StatelessWidget {
  final Country country;
  final VoidCallback onTap;

  const CountryItem({super.key, required this.country, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        child: Row(
          children: [
            Text(country.flag, style: TextStyle(fontSize: 18.sp)),
            SizedBox(width: 15.w),
            Expanded(
              child: Text(
                country.name,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textHeading,
                ),
              ),
            ),
            Text(
              country.dialCode,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textBody,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
