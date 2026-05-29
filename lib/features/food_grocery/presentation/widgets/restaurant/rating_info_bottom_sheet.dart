import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/theme/theme.dart';

class RatingInfoBottomSheet extends StatelessWidget {
  const RatingInfoBottomSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const RatingInfoBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        Container(
          padding: EdgeInsets.all(AppSpacing.screenH).copyWith(top: 30.h),
          width: double.maxFinite,
          height: 336,
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),

          child: Column(
            spacing: 30.h,
            children: [
              Text(
                'How are ratings calculated?',
                style: TextStyle(
                  color: const Color(0xFF121212),
                  fontSize: 24,
                  fontFamily: 'IBM Plex Sans',
                  fontWeight: FontWeight.w600,
                ),
              ),
              DecoratedBox(
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      width: 1.10,
                      color: const Color(0xFFFFC65D),
                    ),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 20.h,
                    horizontal: 8.w,
                  ),
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Info:',
                          style: TextStyle(
                            color: const Color(0xFFD71F1F),
                            fontSize: 14,
                            fontFamily: 'IBM Plex Sans',
                            fontWeight: FontWeight.w500,
                            height: 1.14,
                          ),
                        ),
                        TextSpan(
                          text:
                              ' To calculate the overall star rating and percentage breakdown by star, we don’t use a simple average.\n\nInstead, our system considers things like how recent a review is and if the reviewer bought the item on Amazon.\n\nIt also analyses reviews to verify trustworthiness.',
                          style: TextStyle(
                            color: const Color(0xFF6B768A),
                            fontSize: 14,
                            fontFamily: 'IBM Plex Sans',
                            fontWeight: FontWeight.w500,
                            height: 1.14,
                          ),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),

        // Floating Close Button positioned above the bottom sheet
        Positioned(
          top: -60.h,
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: EdgeInsets.all(12.r),
              decoration: BoxDecoration(
                color: const Color(0xFF333333),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(Icons.close, color: Colors.white, size: 24.r),
            ),
          ),
        ),
      ],
    );
  }
}
