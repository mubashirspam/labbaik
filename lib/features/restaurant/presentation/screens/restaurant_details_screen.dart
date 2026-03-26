import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:labbaik/core/theme/theme.dart';

class RestaurantDetailsScreen extends StatelessWidget {
  const RestaurantDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, size: 18.r, color: AppColors.textHeading),
          onPressed: () => context.pop(),
        ),
        title: Text('Dish Details', style: AppTextStyles.heading3),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 250.h,
                    width: double.infinity,
                    color: Colors.grey[300],
                    child: Center(
                      child: Icon(Icons.fastfood, size: 80.r, color: Colors.grey[500]),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(AppSpacing.screenH),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text('Dish Name', style: AppTextStyles.heading2),
                            ),
                            Icon(Icons.favorite_border, size: 24.r, color: AppColors.primary),
                          ],
                        ),
                        SizedBox(height: 8.h),
                        Text('\$12.99', style: AppTextStyles.heading3.copyWith(color: AppColors.primary)),
                        SizedBox(height: 16.h),
                        Text(
                          'This is a detailed description of the dish. It contains information about ingredients, preparation method, and other relevant details.',
                          style: AppTextStyles.bodyLarge,
                        ),
                        SizedBox(height: 24.h),
                        Text('Customizations', style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
                        SizedBox(height: 12.h),
                        _CustomizationOption(title: 'Size', options: ['Small', 'Medium', 'Large']),
                        SizedBox(height: 12.h),
                        _CustomizationOption(title: 'Spice Level', options: ['Mild', 'Medium', 'Hot']),
                      ],
                    ),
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
            child: Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.remove, size: 18.r),
                        onPressed: () {},
                      ),
                      Text('1', style: AppTextStyles.bodyMedium),
                      IconButton(
                        icon: Icon(Icons.add, size: 18.r),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, AppSpacing.buttonHeight),
                    ),
                    child: Text('Add to Cart', style: AppTextStyles.buttonPrimary),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CustomizationOption extends StatefulWidget {
  final String title;
  final List<String> options;

  const _CustomizationOption({required this.title, required this.options});

  @override
  State<_CustomizationOption> createState() => _CustomizationOptionState();
}

class _CustomizationOptionState extends State<_CustomizationOption> {
  String? _selected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.title, style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
        SizedBox(height: 8.h),
        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: widget.options.map((option) {
            final isSelected = _selected == option;
            return ChoiceChip(
              label: Text(option),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _selected = option;
                });
              },
              backgroundColor: AppColors.background,
              selectedColor: AppColors.primary,
              labelStyle: AppTextStyles.bodyMedium.copyWith(
                color: isSelected ? Colors.white : AppColors.textHeading,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
