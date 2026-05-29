import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/router/route_path.dart';
import '../../../../../core/theme/theme.dart';
import '../../../../../core/widgets/app_network_image.dart';

class MenuGridSection extends StatelessWidget {
  const MenuGridSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
          child: Text('Recommended (70)', style: AppTextStyles.titleMedium),
        ),
        GridView.builder(
          padding: EdgeInsets.all(AppSpacing.screenH),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            mainAxisExtent: 240.h,
            crossAxisCount: 2,
            crossAxisSpacing: 16.w,
            mainAxisSpacing: 16.h,
            childAspectRatio:
                0.60, // Made taller to fit image, title, price, and button
          ),
          itemCount: 4,
          itemBuilder: (context, index) {
            return _MenuGridItem(index: index);
          },
        ),
      ],
    );
  }
}

class _MenuGridItem extends StatelessWidget {
  final int index;

  const _MenuGridItem({required this.index});

  @override
  Widget build(BuildContext context) {
    final bool isVeg = index % 2 == 0;
    final bool hasAddButton = index == 1 || index == 3;
    final String title = isVeg
        ? 'Burger Pizza - Veg Classic'
        : 'Tandoori Loaded Chicken';
    final String price = isVeg ? '99' : '159';
    final String? oldPrice = isVeg ? null : '199';

    return GestureDetector(
      onTap: () {
        context.go(RoutePath.menu('1'));
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10.h,
        children: [
          SizedBox(
            height: 125.h,
            child: Stack(
              children: [
                Container(
                  width: .maxFinite,
                  height: .maxFinite,
                  decoration: BoxDecoration(borderRadius: .circular(12.r)),
                  clipBehavior: Clip.antiAlias,
                  child: AppNetworkImage(
                    url: isVeg
                        ? 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400'
                        : 'https://images.unsplash.com/photo-1586816001966-79b736744398?w=400',
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 8.h,
                  right: 8.w,
                  child: Icon(
                    Icons.favorite_border,
                    color: Colors.white,
                    size: 20.r,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                // Tags and Rating Row
                Row(
                  children: [
                    // Veg/Non-Veg icon
                    Container(
                      width: 10.r,
                      height: 10.r,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: isVeg
                              ? const Color(0xFF5B8A22)
                              : AppColors.error,
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(2.r),
                      ),
                      child: Center(
                        child: Container(
                          width: 5.r,
                          height: 5.r,
                          decoration: BoxDecoration(
                            color: isVeg
                                ? const Color(0xFF5B8A22)
                                : AppColors.error,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 4.w),

                    // Best Seller tag
                    if (isVeg)
                      SvgPicture.asset('assets/icons/food/Bestseller.svg'),

                    const Spacer(),

                    // Rating
                    Icon(Icons.star, color: Colors.amber, size: 12.r),
                    SizedBox(width: 2.w),
                    Text(
                      '4.2 (81)',
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.textHeading,
                        fontWeight: FontWeight.w600,
                        fontSize: 10.sp,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6.h),

                // Title
                Text(
                  title,
                  style: AppTextStyles.titleMedium.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textHeading,
                    height: 1.2,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

                const Spacer(),

                // Price and Action Button
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (oldPrice != null)
                          Row(
                            spacing: 2.w,
                            children: [
                              SvgPicture.asset(
                                "assets/icons/omr.svg",
                                width: 12.w,

                                colorFilter: ColorFilter.mode(
                                  AppColors.textBody,
                                  BlendMode.srcIn,
                                ),
                              ),
                              Text(
                                oldPrice,
                                style: AppTextStyles.caption.copyWith(
                                  color: AppColors.textBody,
                                  decoration: TextDecoration.lineThrough,
                                  fontSize: 10.sp,
                                ),
                              ),
                            ],
                          ),
                        Row(
                          spacing: 2.w,
                          children: [
                            SvgPicture.asset(
                              "assets/icons/omr.svg",
                              width: 20.w,

                              colorFilter: ColorFilter.mode(
                                AppColors.primary,
                                BlendMode.srcIn,
                              ),
                            ),
                            Text(
                              price,
                              style: AppTextStyles.bodyMedium.copyWith(
                                fontWeight: FontWeight.w700,
                                color: AppColors.error,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    if (hasAddButton)
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6.r),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Text(
                          'ADD',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.error,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      )
                    else
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6.r),
                          border: Border.all(color: AppColors.error),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.remove,
                              color: AppColors.error,
                              size: 16.r,
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              '2',
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: AppColors.error,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Icon(Icons.add, color: AppColors.error, size: 16.r),
                          ],
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
