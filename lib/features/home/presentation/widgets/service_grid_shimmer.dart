import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import 'package:labbaik/core/theme/theme.dart';

import 'widgets.dart';


class ServiceGridShimmer extends StatelessWidget {
  final ServiceGridMode mode;

  const ServiceGridShimmer({
    super.key,
    this.mode = ServiceGridMode.home,
  });

  @override
  Widget build(BuildContext context) {
    final gap = AppSpacing.sm;

    return Shimmer.fromColors(
      baseColor: AppColors.surface,
      highlightColor: Colors.grey[200]!,
      period: const Duration(milliseconds: 1400),
      child: mode == ServiceGridMode.home
          ? _HomeShimmerLayout(gap: gap)
          : _AllCategoriesShimmerLayout(gap: gap),
    );
  }
}

// ─── Home shimmer: mirrors the exact 4-row staggered layout ───────────────────

class _HomeShimmerLayout extends StatelessWidget {
  final double gap;
  const _HomeShimmerLayout({required this.gap});

  @override
  Widget build(BuildContext context) {
    final h = 110.h;
    return Column(
      children: [
        // Row 1 — equal
        SizedBox(
          height: h,
          child: Row(children: [
            Expanded(child: _ShimmerCard()),
            SizedBox(width: gap),
            Expanded(child: _ShimmerCard()),
          ]),
        ),
        SizedBox(height: gap),
        // Row 2 — wide left
        SizedBox(
          height: h,
          child: Row(children: [
            Expanded(flex: 2, child: _ShimmerCard()),
            SizedBox(width: gap),
            Expanded(child: _ShimmerCard()),
          ]),
        ),
        SizedBox(height: gap),
        // Row 3 — equal
        SizedBox(
          height: h,
          child: Row(children: [
            Expanded(child: _ShimmerCard()),
            SizedBox(width: gap),
            Expanded(child: _ShimmerCard()),
          ]),
        ),
        SizedBox(height: gap),
        // Row 4 — equal (last item + view all placeholder)
        SizedBox(
          height: h,
          child: Row(children: [
            Expanded(child: _ShimmerCard()),
            SizedBox(width: gap),
            Expanded(child: _ShimmerCard()),
          ]),
        ),
      ],
    );
  }
}

// ─── All categories shimmer: repeating staggered pattern ──────────────────────

class _AllCategoriesShimmerLayout extends StatelessWidget {
  final double gap;
  const _AllCategoriesShimmerLayout({required this.gap});

  @override
  Widget build(BuildContext context) {
    final h = 110.h;
    return Column(
      children: [
        for (int i = 0; i < 5; i++) ...[
          SizedBox(
            height: h,
            child: Row(
              children: i % 2 == 0
                  ? [
                      Expanded(child: _ShimmerCard()),
                      SizedBox(width: gap),
                      Expanded(child: _ShimmerCard()),
                    ]
                  : [
                      Expanded(flex: 2, child: _ShimmerCard()),
                      SizedBox(width: gap),
                      Expanded(child: _ShimmerCard()),
                    ],
            ),
          ),
          if (i < 4) SizedBox(height: gap),
        ],
      ],
    );
  }
}

// ─── Single shimmer card ───────────────────────────────────────────────────────

class _ShimmerCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      padding: EdgeInsets.all(10.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Center(
              child: Container(
                width: 36.r,
                height: 36.r,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
            ),
          ),
          Container(
            height: 10.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(4.r),
            ),
          ),
          SizedBox(height: 4.h),
          Container(
            height: 8.h,
            width: 60.w,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(4.r),
            ),
          ),
        ],
      ),
    );
  }
}