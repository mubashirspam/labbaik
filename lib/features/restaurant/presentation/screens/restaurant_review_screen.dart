import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:labbaik/core/theme/theme.dart';

class RestaurantReviewScreen extends StatelessWidget {
  const RestaurantReviewScreen({super.key});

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
        title: Text('Reviews', style: AppTextStyles.heading3),
      ),
      body: Column(
        children: [
          _RatingSummary(),
          SizedBox(height: 16.h),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
              itemCount: 10,
              separatorBuilder: (_, __) => Divider(height: 32.h),
              itemBuilder: (_, index) => _ReviewItem(),
            ),
          ),
        ],
      ),
    );
  }
}

class _RatingSummary extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.screenH),
      decoration: BoxDecoration(
        color: AppColors.inputBackground,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          Column(
            children: [
              Text('4.2', style: AppTextStyles.heading1),
              Row(
                children: List.generate(5, (index) {
                  return Icon(
                    index < 4 ? Icons.star : Icons.star_border,
                    size: 16.r,
                    color: Colors.amber,
                  );
                }),
              ),
              SizedBox(height: 4.h),
              Text('0.6k ratings', style: AppTextStyles.caption),
            ],
          ),
          SizedBox(width: 24.w),
          Expanded(
            child: Column(
              children: [
                _RatingBar(stars: 5, count: 450),
                _RatingBar(stars: 4, count: 120),
                _RatingBar(stars: 3, count: 25),
                _RatingBar(stars: 2, count: 4),
                _RatingBar(stars: 1, count: 1),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RatingBar extends StatelessWidget {
  final int stars;
  final int count;

  const _RatingBar({required this.stars, required this.count});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2.h),
      child: Row(
        children: [
          Text('$stars', style: AppTextStyles.caption),
          SizedBox(width: 4.w),
          Icon(Icons.star, size: 12.r, color: Colors.amber),
          SizedBox(width: 8.w),
          Expanded(
            child: LinearProgressIndicator(
              value: count / 600,
              backgroundColor: AppColors.border,
              valueColor: AlwaysStoppedAnimation(Colors.amber),
            ),
          ),
          SizedBox(width: 8.w),
          Text('$count', style: AppTextStyles.caption),
        ],
      ),
    );
  }
}

class _ReviewItem extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 20.r,
              backgroundColor: AppColors.inputBackground,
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
        SizedBox(height: 12.h),
        Row(
          children: [
            TextButton.icon(
              onPressed: () {},
              icon: Icon(Icons.thumb_up_outlined, size: 16.r),
              label: Text('12', style: AppTextStyles.caption),
            ),
            TextButton.icon(
              onPressed: () {},
              icon: Icon(Icons.comment_outlined, size: 16.r),
              label: Text('Reply', style: AppTextStyles.caption),
            ),
          ],
        ),
      ],
    );
  }
}
