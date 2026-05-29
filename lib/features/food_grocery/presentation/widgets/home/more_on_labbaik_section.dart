import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:labbaik/core/theme/theme.dart';

class MoreOnLabbaikSection extends StatelessWidget {
  const MoreOnLabbaikSection({super.key});

  static const _cards = [
    _MoreCardData(
      titlePart1: 'Offer ',
      titlePart2: 'Zone',
      color1: Color(0xFF5D1FD8),
      color2: Color(0xFF121212),
      borderColor: Color(0xFF5D1FD8),
      imageUrl: 'assets/images/offer.png',
    ),
    _MoreCardData(
      titlePart1: 'Deal of the\n',
      titlePart2: 'Day',
      color1: Color(0xFFD81F1F),
      color2: Color(0xFF121212),
      borderColor: Color(0xFFD81F1F),
      imageUrl: 'assets/images/day.png',
    ),
    _MoreCardData(
      titlePart1: 'New ',
      titlePart2: 'Arrival',
      color1: Color(0xFFD81F1F),
      color2: Color(0xFF121212),
      borderColor: Color(0xFFD87C1F),
      imageUrl: 'assets/images/new.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Text(
            'MORE ON LABBAIK',
            style: AppTextStyles.titleMedium.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 16.sp,
            ),
          ),
        ),
        SizedBox(height: 16.h),
        SizedBox(
          height: 110.h,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Row(
              spacing: AppSpacing.sm,
              children: List.generate(_cards.length, (index) {
                return _MoreCard(data: _cards[index]);
              }),
            ),
          ),
        ),
      ],
    );
  }
}

class _MoreCardData {
  final String titlePart1;
  final String titlePart2;
  final Color color1;
  final Color color2;
  final Color borderColor;
  final String imageUrl;

  const _MoreCardData({
    required this.titlePart1,
    required this.titlePart2,
    required this.color1,
    required this.color2,
    required this.borderColor,
    required this.imageUrl,
  });
}

class _MoreCard extends StatelessWidget {
  final _MoreCardData data;

  const _MoreCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5.r),

          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [data.borderColor, data.borderColor.withValues(alpha: 0.0)],
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(3.r),
          child: ColoredBox(
            color: AppColors.background,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5.r),
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: .center,
                  colors: [
                    data.borderColor.withValues(alpha: 0.15),
                    data.borderColor.withValues(alpha: 0.0),
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                spacing: AppSpacing.xs,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                    ).copyWith(top: AppSpacing.sm),
                    child: RichText(
                      text: TextSpan(
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 14.sp,
                          height: 1.2,
                        ),
                        children: [
                          TextSpan(
                            text: data.titlePart1,
                            style: TextStyle(color: data.color1),
                          ),
                          TextSpan(
                            text: data.titlePart2,
                            style: TextStyle(color: data.color2),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Image.asset(
                      data.imageUrl,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) =>
                          const SizedBox(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
