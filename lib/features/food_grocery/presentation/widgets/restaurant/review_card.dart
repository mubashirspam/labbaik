import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/theme/theme.dart';

// ─── Data models ─────────────────────────────────────────────────────────────

class ReviewItem {
  final String id;
  final String userName;
  final double rating;
  final String reviewText;
  final String timeAgo;
  final bool isVerified;
  final bool isHelpfulVoted;
  final RestaurantReply? restaurantReply;

  const ReviewItem({
    required this.id,
    required this.userName,
    required this.rating,
    required this.reviewText,
    required this.timeAgo,
    this.isVerified = false,
    this.isHelpfulVoted = false,
    this.restaurantReply,
  });
}

class RestaurantReply {
  final String restaurantName;
  final String location;
  final String text;

  const RestaurantReply({
    required this.restaurantName,
    required this.location,
    required this.text,
  });
}

// ─── Helpers ──────────────────────────────────────────────────────────────────

Color reviewRatingBadgeColor(double rating) {
  if (rating >= 3.0) return const Color(0xFF6D9E1B);
  if (rating >= 2.0) return const Color(0xFFE57C00);
  return AppColors.primary;
}

// ─── ReviewCard ──────────────────────────────────────────────────────────────

class ReviewCard extends StatelessWidget {
  final ReviewItem review;
  final bool isHelpfulVoted;
  final VoidCallback? onHelpfulTap;

  const ReviewCard({
    super.key,
    required this.review,
    required this.isHelpfulVoted,
    this.onHelpfulTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Divider(
          height: 14.w,
          thickness: 10.w,
          color: AppColors.inputBackground,
        ),
        SizedBox(height: 24.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ReviewHeader(review: review),
              SizedBox(height: 20.h),
              Text(
                review.reviewText,
                style: AppTextStyles.bodyLarge.copyWith(
                  color: AppColors.textHeading,
                  height: 1.5,
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                review.timeAgo,
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textBody,
                ),
              ),

              SizedBox(height: 16.h),
            ],
          ),
        ),
        if (review.restaurantReply != null) ...[
          SizedBox(height: 10.h),
          _RestaurantReplyCard(reply: review.restaurantReply!),
        ],
        Divider(
          height: 1,
          thickness: 1,
          indent: AppSpacing.screenH,
          endIndent: AppSpacing.screenH,
          color: AppColors.border,
        ),
        _ActionsRow(
          review: review,
          isHelpfulVoted: isHelpfulVoted,
          onHelpfulTap: onHelpfulTap,
        ),
      ],
    );
  }
}

// ─── Review Header ────────────────────────────────────────────────────────────

class _ReviewHeader extends StatelessWidget {
  final ReviewItem review;

  const _ReviewHeader({required this.review});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 55.r,
          height: 55.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.surface,
          ),
          child: Icon(Icons.person, color: AppColors.textHint, size: 28.r),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 6.h),
              Text(review.userName, style: AppTextStyles.titleSmall),
              SizedBox(height: 6.h),
              if (review.isVerified)
                Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: const Color(0xFF1F9952),
                      size: 14.r,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      'Verified Order',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: const Color(0xFF1F9952),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 5.h),
          decoration: BoxDecoration(
            color: reviewRatingBadgeColor(review.rating),
            borderRadius: BorderRadius.circular(5.r),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.star, color: Colors.white, size: 11.r),
              SizedBox(width: 4.w),
              Text(
                review.rating.toStringAsFixed(1),
                style: AppTextStyles.bodyMedium.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─── Restaurant Reply Card ────────────────────────────────────────────────────

class _RestaurantReplyCard extends StatelessWidget {
  final RestaurantReply reply;

  const _RestaurantReplyCard({required this.reply});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(color: AppColors.inputBackground),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: .center,
            mainAxisAlignment: .center,
            children: [
              CircleAvatar(
                backgroundColor: AppColors.background,
                radius: 27.r,
                child: Icon(
                  Icons.restaurant,
                  size: 22.r,
                  color: AppColors.textBody,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      reply.restaurantName,
                      style: AppTextStyles.titleMedium,
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      reply.location,
                      style: AppTextStyles.bodyMedium.copyWith(
                        // color: AppColors.textBody,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          RichText(
            text: TextSpan(
              text: reply.text,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textPrimary,
                height: 1.5,
              ),
              children: [
                WidgetSpan(
                  child: GestureDetector(
                    onTap: () {},
                    child: Text(
                      ' Read more',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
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
}

// ─── Actions Row ──────────────────────────────────────────────────────────────

class _ActionsRow extends StatelessWidget {
  final ReviewItem review;
  final bool isHelpfulVoted;
  final VoidCallback? onHelpfulTap;

  const _ActionsRow({
    required this.review,
    required this.isHelpfulVoted,
    this.onHelpfulTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.screenH,
        vertical: 14.h,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: onHelpfulTap,
            child: Row(
              children: [
                SvgPicture.asset(
                  isHelpfulVoted
                      ? 'assets/icons/food/ThumbsupA.svg'
                      : 'assets/icons/food/Thumbsup.svg',
                  width: 18.r,
                  height: 18.r,
                  colorFilter: isHelpfulVoted
                      ? ColorFilter.mode(AppColors.primary, BlendMode.srcIn)
                      : ColorFilter.mode(AppColors.textBody, BlendMode.srcIn),
                ),
                SizedBox(width: 8.w),
                Text(
                  'Helpful',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: isHelpfulVoted
                        ? AppColors.primary
                        : AppColors.textBody,
                    fontWeight: isHelpfulVoted
                        ? FontWeight.w600
                        : FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () {},
            child: Row(
              children: [
                SvgPicture.asset(
                  'assets/icons/food/Comment.svg',
                  width: 18.r,
                  height: 18.r,
                  colorFilter: ColorFilter.mode(
                    AppColors.textBody,
                    BlendMode.srcIn,
                  ),
                ),
                SizedBox(width: 8.w),
                Text(
                  'Comment',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textBody,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () {},
            child: Row(
              children: [
                SvgPicture.asset(
                  'assets/icons/food/Share.svg',
                  width: 16.r,
                  height: 16.r,
                  colorFilter: ColorFilter.mode(
                    AppColors.textBody,
                    BlendMode.srcIn,
                  ),
                ),
                SizedBox(width: 8.w),
                Text(
                  'Share',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textBody,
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
