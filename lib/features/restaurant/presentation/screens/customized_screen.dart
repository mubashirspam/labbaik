import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:labbaik/core/theme/theme.dart';

class CustomizedScreen extends StatefulWidget {
  const CustomizedScreen({super.key});

  @override
  State<CustomizedScreen> createState() => _CustomizedScreenState();
}

class _CustomizedScreenState extends State<CustomizedScreen> {
  final Map<String, dynamic> _selections = {};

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
        title: Text('Customize', style: AppTextStyles.heading3),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(AppSpacing.screenH),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _DishHeader(),
                  SizedBox(height: 24.h),
                  _CustomizationSection(
                    title: 'Size',
                    required: true,
                    options: ['Small', 'Medium', 'Large'],
                    onChanged: (value) {
                      setState(() {
                        _selections['size'] = value;
                      });
                    },
                  ),
                  SizedBox(height: 24.h),
                  _CustomizationSection(
                    title: 'Spice Level',
                    required: false,
                    options: ['Mild', 'Medium', 'Hot', 'Extra Hot'],
                    onChanged: (value) {
                      setState(() {
                        _selections['spice'] = value;
                      });
                    },
                  ),
                  SizedBox(height: 24.h),
                  _AddOnsSection(
                    onChanged: (addOns) {
                      setState(() {
                        _selections['addOns'] = addOns;
                      });
                    },
                  ),
                  SizedBox(height: 24.h),
                  Text('Special Instructions', style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
                  SizedBox(height: 12.h),
                  TextField(
                    maxLines: 3,
                    style: AppTextStyles.bodyMedium,
                    decoration: InputDecoration(
                      hintText: 'Any special requests?',
                      hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
                      filled: true,
                      fillColor: AppColors.inputBackground,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.r),
                        borderSide: BorderSide(color: AppColors.border),
                      ),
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
                    onPressed: () => context.pop(),
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, AppSpacing.buttonHeight),
                    ),
                    child: Text('Add to Cart - \$12.99', style: AppTextStyles.buttonPrimary),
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

class _DishHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Dish Name', style: AppTextStyles.heading2),
              SizedBox(height: 4.h),
              Text('\$12.99', style: AppTextStyles.bodyLarge.copyWith(color: AppColors.primary)),
            ],
          ),
        ),
        Container(
          width: 80.w,
          height: 80.w,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Icon(Icons.fastfood, size: 30.r, color: Colors.grey[400]),
        ),
      ],
    );
  }
}

class _CustomizationSection extends StatefulWidget {
  final String title;
  final bool required;
  final List<String> options;
  final ValueChanged<String> onChanged;

  const _CustomizationSection({
    required this.title,
    required this.required,
    required this.options,
    required this.onChanged,
  });

  @override
  State<_CustomizationSection> createState() => _CustomizationSectionState();
}

class _CustomizationSectionState extends State<_CustomizationSection> {
  String? _selected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(widget.title, style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
            if (widget.required) ...[
              SizedBox(width: 4.w),
              Text('*', style: AppTextStyles.bodyLarge.copyWith(color: AppColors.primary)),
            ],
          ],
        ),
        SizedBox(height: 12.h),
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
                  widget.onChanged(option);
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

class _AddOnsSection extends StatefulWidget {
  final ValueChanged<List<String>> onChanged;

  const _AddOnsSection({required this.onChanged});

  @override
  State<_AddOnsSection> createState() => _AddOnsSectionState();
}

class _AddOnsSectionState extends State<_AddOnsSection> {
  final List<String> _selected = [];
  final List<Map<String, dynamic>> _addOns = [
    {'name': 'Extra Cheese', 'price': 2.0},
    {'name': 'Extra Sauce', 'price': 1.5},
    {'name': 'Extra Vegetables', 'price': 2.5},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Add-ons (Optional)', style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
        SizedBox(height: 12.h),
        ..._addOns.map((addOn) {
          final isSelected = _selected.contains(addOn['name']);
          return CheckboxListTile(
            value: isSelected,
            onChanged: (value) {
              setState(() {
                if (value == true) {
                  _selected.add(addOn['name']);
                } else {
                  _selected.remove(addOn['name']);
                }
                widget.onChanged(_selected);
              });
            },
            title: Text(addOn['name'], style: AppTextStyles.bodyMedium),
            subtitle: Text('+\$${addOn['price']}', style: AppTextStyles.caption),
            activeColor: AppColors.primary,
            contentPadding: EdgeInsets.zero,
          );
        }),
      ],
    );
  }
}
