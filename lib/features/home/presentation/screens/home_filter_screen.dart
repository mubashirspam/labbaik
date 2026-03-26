import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:labbaik/core/theme/theme.dart';

class HomeFilterScreen extends StatefulWidget {
  const HomeFilterScreen({super.key});

  @override
  State<HomeFilterScreen> createState() => _HomeFilterScreenState();
}

class _HomeFilterScreenState extends State<HomeFilterScreen> {
  String _selectedSort = 'Relevance';
  RangeValues _priceRange = const RangeValues(0, 500);
  String _selectedRating = 'Any';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.close, color: AppColors.textHeading),
          onPressed: () => context.pop(),
        ),
        title: Text('Filter & Sort', style: AppTextStyles.heading3),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _selectedSort = 'Relevance';
                _priceRange = const RangeValues(0, 500);
                _selectedRating = 'Any';
              });
            },
            child: Text('Reset', style: AppTextStyles.captionLink),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(AppSpacing.screenH),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Sort By',
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  _SortOptions(
                    selected: _selectedSort,
                    onChanged: (value) => setState(() => _selectedSort = value),
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    'Price Range',
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  RangeSlider(
                    values: _priceRange,
                    min: 0,
                    max: 500,
                    divisions: 50,
                    activeColor: AppColors.primary,
                    labels: RangeLabels(
                      '\$${_priceRange.start.round()}',
                      '\$${_priceRange.end.round()}',
                    ),
                    onChanged: (values) => setState(() => _priceRange = values),
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    'Rating',
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  _RatingOptions(
                    selected: _selectedRating,
                    onChanged: (value) =>
                        setState(() => _selectedRating = value),
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.all(AppSpacing.screenH),
            decoration: BoxDecoration(
              color: AppColors.background,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: SizedBox(
              width: double.infinity,
              height: AppSpacing.buttonHeight,
              child: ElevatedButton(
                onPressed: () => context.pop(),
                child: Text(
                  'Apply Filters',
                  style: AppTextStyles.buttonPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SortOptions extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onChanged;

  const _SortOptions({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final options = [
      'Relevance',
      'Price: Low to High',
      'Price: High to Low',
      'Rating',
      'Delivery Time',
    ];
    return Column(
      children: options.map((option) {
        return RadioListTile<String>(
          value: option,
          groupValue: selected,
          onChanged: (value) => onChanged(value!),
          title: Text(option, style: AppTextStyles.bodyMedium),
          activeColor: AppColors.primary,
          contentPadding: EdgeInsets.zero,
        );
      }).toList(),
    );
  }
}

class _RatingOptions extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onChanged;

  const _RatingOptions({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final options = ['Any', '4.5+', '4.0+', '3.5+', '3.0+'];
    return Wrap(
      spacing: 8.w,
      runSpacing: 8.h,
      children: options.map((option) {
        final isSelected = selected == option;
        return ChoiceChip(
          label: Text(option),
          selected: isSelected,
          onSelected: (selected) => onChanged(option),
          backgroundColor: AppColors.background,
          selectedColor: AppColors.primary,
          labelStyle: AppTextStyles.bodyMedium.copyWith(
            color: isSelected ? Colors.white : AppColors.textHeading,
          ),
        );
      }).toList(),
    );
  }
}
