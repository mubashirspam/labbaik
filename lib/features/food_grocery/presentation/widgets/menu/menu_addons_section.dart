import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/theme/theme.dart';

class MenuAddonsSection extends StatefulWidget {
  const MenuAddonsSection({super.key});

  @override
  State<MenuAddonsSection> createState() => _MenuAddonsSectionState();
}

class _MenuAddonsSectionState extends State<MenuAddonsSection> {
  String _selectedCrust = 'Small Pizza';

  final Map<String, bool> _selectedSoups = {
    'Chicken Barado': false,
    'Chicken Shwarma': true,
  };

  bool get _allSoupsSelected => _selectedSoups.values.every((v) => v);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Single Choice Section (Radio)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
            child: Text(
              'Your Choice of Crust',
              style: AppTextStyles.titleMedium,
            ),
          ),

          _buildRadioItem(title: 'Small Pizza', price: ' 0.100'),
          _buildRadioItem(title: 'Medium Pizza', price: ' 0.99'),
          _buildRadioItem(title: 'Large Pizza', price: ' 0.120'),

          SizedBox(height: 8.h),

          // Multi Choice Section (Checkbox)
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.screenH,
            ).copyWith(top: 16.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Your Choice of Soups', style: AppTextStyles.titleMedium),
                GestureDetector(
                  onTap: () {
                    final newValue = !_allSoupsSelected;
                    setState(() {
                      for (var key in _selectedSoups.keys) {
                        _selectedSoups[key] = newValue;
                      }
                    });
                  },
                  child: Row(
                    children: [
                      Text(
                        'Select all',
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.textHeading,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      _buildCustomCheckbox(_allSoupsSelected),
                    ],
                  ),
                ),
              ],
            ),
          ),

          ..._selectedSoups.keys.map((soup) {
            return _buildCheckboxItem(
              title: soup,
              price: soup == 'Chicken Barado' ? ' 0.100' : ' 0.99',
              value: _selectedSoups[soup]!,
              onChanged: (val) {
                setState(() {
                  _selectedSoups[soup] = val ?? false;
                });
              },
            );
          }),

          SizedBox(height: 16.h),

          // Minimum Order Value Banner
          Container(
            width: double.infinity,
            height: 60.h,
            padding: EdgeInsets.only(left: 16.w),

            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [const Color(0xFFFBE1E0), const Color(0xFFEBC1BA)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 60.h,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,

                    children: [
                      Text(
                        'Minimum order value',
                        style: AppTextStyles.bodyLarge.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.textHeading,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFCDFF3F), // Neon green
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                        child: Row(
                          children: [
                            SvgPicture.asset(
                              "assets/icons/omr.svg",
                              width: 20.w,
                              colorFilter: ColorFilter.mode(
                                AppColors.textHeading,
                                BlendMode.srcIn,
                              ),
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              '5.000',
                              style: AppTextStyles.bodyMedium.copyWith(
                                fontWeight: FontWeight.w700,
                                color: AppColors.textHeading,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // Assuming coin image asset, using placeholder icon if not found
                Positioned(
                  right: -10.w,
                  bottom: -15.h,
                  child: CircleAvatar(
                    radius: 35.r,
                    backgroundColor: Colors.orange.withValues(alpha: 0.5),
                    child: Image.asset(
                      'assets/images/Coin.png',
                      width: 40.r,
                      height: 40.r,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRadioItem({required String title, required String price}) {
    final isSelected = _selectedCrust == title;
    return InkWell(
      onTap: () {
        setState(() {
          _selectedCrust = title;
        });
      },
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.screenH,
          vertical: 8.h,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.bodyLarge.copyWith(
                  color: AppColors.textHeading,
                ),
              ),
            ),
            SvgPicture.asset(
              "assets/icons/omr.svg",
              width: 20.w,

              colorFilter: ColorFilter.mode(Color(0xFF6B7280), BlendMode.srcIn),
            ),
            Text(
              price,
              style: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
                color: const Color(0xFF6B7280), // Gray color from design
              ),
            ),
            SizedBox(width: 16.w),
            Container(
              width: 24.r,
              height: 24.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.error : const Color(0xFF9CA3AF),
                  width: isSelected ? 1.5 : 1,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 12.r,
                        height: 12.r,
                        decoration: BoxDecoration(
                          color: AppColors.error,
                          shape: BoxShape.circle,
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCheckboxItem({
    required String title,
    required String price,
    required bool value,
    required ValueChanged<bool?> onChanged,
  }) {
    return InkWell(
      onTap: () => onChanged(!value),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.screenH,
          vertical: 14.h,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.bodyLarge.copyWith(
                  color: AppColors.textHeading,
                ),
              ),
            ),
            SvgPicture.asset(
              "assets/icons/omr.svg",
              width: 20.w,

              colorFilter: ColorFilter.mode(Color(0xFF6B7280), BlendMode.srcIn),
            ),
            Text(
              price,
              style: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
                color: const Color(0xFF6B7280), // Gray color from design
              ),
            ),
            SizedBox(width: 16.w),
            _buildCustomCheckbox(value),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomCheckbox(bool isSelected) {
    return Container(
      width: 22.r,
      height: 22.r,
      decoration: BoxDecoration(
        color: isSelected ? AppColors.error : Colors.transparent,
        borderRadius: BorderRadius.circular(6.r),
        border: Border.all(
          color: isSelected ? AppColors.error : const Color(0xFF9CA3AF),
          width: 1.5,
        ),
      ),
      child: isSelected
          ? Icon(Icons.check, color: Colors.white, size: 16.r)
          : null,
    );
  }
}
