import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:labbaik/core/theme/theme.dart';

class RestaurantReplyScreen extends StatefulWidget {
  const RestaurantReplyScreen({super.key});

  @override
  State<RestaurantReplyScreen> createState() => _RestaurantReplyScreenState();
}

class _RestaurantReplyScreenState extends State<RestaurantReplyScreen> {
  final _replyController = TextEditingController();

  @override
  void dispose() {
    _replyController.dispose();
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
        title: Text('Reply to Review', style: AppTextStyles.heading3),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(AppSpacing.screenH),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _OriginalReview(),
                  SizedBox(height: 24.h),
                  Text('Your Reply', style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
                  SizedBox(height: 12.h),
                  TextField(
                    controller: _replyController,
                    maxLines: 6,
                    style: AppTextStyles.bodyMedium,
                    decoration: InputDecoration(
                      hintText: 'Write your reply...',
                      hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
                      filled: true,
                      fillColor: AppColors.inputBackground,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.r),
                        borderSide: BorderSide(color: AppColors.border),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.r),
                        borderSide: BorderSide(color: AppColors.border),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.r),
                        borderSide: BorderSide(color: AppColors.primary),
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
            child: SizedBox(
              width: double.infinity,
              height: AppSpacing.buttonHeight,
              child: ElevatedButton(
                onPressed: () => context.pop(),
                child: Text('Submit Reply', style: AppTextStyles.buttonPrimary),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OriginalReview extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.inputBackground,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20.r,
                backgroundColor: AppColors.background,
                child: Icon(Icons.person, size: 20.r, color: AppColors.textBody),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('John Doe', style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                    Text('2 days ago', style: AppTextStyles.caption),
                  ],
                ),
              ),
              Row(
                children: List.generate(5, (index) {
                  return Icon(
                    index < 4 ? Icons.star : Icons.star_border,
                    size: 14.r,
                    color: Colors.amber,
                  );
                }),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            'Great food and excellent service! Would definitely recommend to friends and family.',
            style: AppTextStyles.bodyLarge,
          ),
        ],
      ),
    );
  }
}
