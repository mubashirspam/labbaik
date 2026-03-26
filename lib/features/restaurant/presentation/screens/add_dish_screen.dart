import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:labbaik/core/theme/theme.dart';

class AddDishScreen extends StatefulWidget {
  const AddDishScreen({super.key});

  @override
  State<AddDishScreen> createState() => _AddDishScreenState();
}

class _AddDishScreenState extends State<AddDishScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  String _selectedCategory = 'Main Course';

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    super.dispose();
  }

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
        title: Text('Add New Dish', style: AppTextStyles.heading3),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(AppSpacing.screenH),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _ImageUploadSection(),
                    SizedBox(height: 24.h),
                    Text('Dish Name', style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                    SizedBox(height: 8.h),
                    TextFormField(
                      controller: _nameController,
                      style: AppTextStyles.bodyMedium,
                      decoration: InputDecoration(
                        hintText: 'Enter dish name',
                        hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
                        filled: true,
                        fillColor: AppColors.inputBackground,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                          borderSide: BorderSide(color: AppColors.border),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter dish name';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16.h),
                    Text('Description', style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                    SizedBox(height: 8.h),
                    TextFormField(
                      controller: _descriptionController,
                      maxLines: 4,
                      style: AppTextStyles.bodyMedium,
                      decoration: InputDecoration(
                        hintText: 'Enter description',
                        hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
                        filled: true,
                        fillColor: AppColors.inputBackground,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                          borderSide: BorderSide(color: AppColors.border),
                        ),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Text('Price', style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                    SizedBox(height: 8.h),
                    TextFormField(
                      controller: _priceController,
                      keyboardType: TextInputType.number,
                      style: AppTextStyles.bodyMedium,
                      decoration: InputDecoration(
                        hintText: '0.00',
                        hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
                        prefixText: '\$ ',
                        filled: true,
                        fillColor: AppColors.inputBackground,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                          borderSide: BorderSide(color: AppColors.border),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter price';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16.h),
                    Text('Category', style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                    SizedBox(height: 8.h),
                    DropdownButtonFormField<String>(
                      value: _selectedCategory,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: AppColors.inputBackground,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.r),
                          borderSide: BorderSide(color: AppColors.border),
                        ),
                      ),
                      items: ['Main Course', 'Appetizer', 'Dessert', 'Beverage']
                          .map((category) => DropdownMenuItem(
                                value: category,
                                child: Text(category, style: AppTextStyles.bodyMedium),
                              ))
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedCategory = value!;
                        });
                      },
                    ),
                  ],
                ),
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
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    context.pop();
                  }
                },
                child: Text('Add Dish', style: AppTextStyles.buttonPrimary),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ImageUploadSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Dish Image', style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
        SizedBox(height: 8.h),
        Container(
          height: 200.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.inputBackground,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: AppColors.border, style: BorderStyle.solid),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.cloud_upload_outlined, size: 48.r, color: AppColors.textHint),
              SizedBox(height: 8.h),
              Text('Tap to upload image', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint)),
              SizedBox(height: 4.h),
              Text('PNG, JPG (Max 5MB)', style: AppTextStyles.caption),
            ],
          ),
        ),
      ],
    );
  }
}
