import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/router/route_path.dart';
import '../../../../../core/theme/theme.dart';
import '../../../../../core/widgets/app_network_image.dart';
import '../../../domain/entities/restaurant.dart';

class RestaurantListCard extends StatelessWidget {
  final Restaurant restaurant;

  const RestaurantListCard({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    final averageRating = restaurant.rating.isNotEmpty
        ? restaurant.rating.map((r) => r.rating ?? 0).reduce((a, b) => a + b) /
              restaurant.rating.length
        : 0.0;

    final firstOffer = restaurant.offers.isNotEmpty
        ? restaurant.offers.first
        : null;
    final imageUrl = restaurant.profileImages;

    final logoUrl = restaurant.brandLogo;

    return GestureDetector(
      onTap: () {
        context.push(RoutePath.restaurant(restaurant.id));
      },
      child: Container(
        margin: EdgeInsets.only(
          left: AppSpacing.md,
          right: AppSpacing.md,
          bottom: 16.h,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 110.w,
              child: Stack(
                children: [
                  AppNetworkImage(
                    width: 110.w,
                    height: 125.w,
                    url: imageUrl,
                    fit: BoxFit.cover,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 110.h,
                      decoration: ShapeDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.center,
                          colors: [
                            Colors.black,
                            Colors.black.withValues(alpha: 0),
                          ],
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: EdgeInsets.all(AppSpacing.sm),
                      child: Row(
                        mainAxisSize: .max,
                        mainAxisAlignment: .spaceBetween,
                        crossAxisAlignment: .start,
                        children: [
                          AppNetworkImage(
                            width: 35.w,
                            height: 35.h,
                            url: logoUrl,
                            fit: BoxFit.cover,
                            borderRadius: BorderRadius.circular(100),
                          ),
                          Spacer(),

                          SvgPicture.asset("assets/icons/food/Like.svg"),
                        ],
                      ),
                    ),
                  ),

                  if (firstOffer != null && firstOffer.discountPercent != null)
                    Positioned(
                      bottom: 8.h,
                      left: 8.w,
                      child: Column(
                        children: [
                          Text(
                            '${firstOffer.title}',
                            style: AppTextStyles.bodyLarge.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          // Text(
                          //   'on ${firstOffer.deliveryofferValue} SAR',
                          //   style: AppTextStyles.bodySmall.copyWith(
                          //     color: Colors.white,
                          //     fontWeight: FontWeight.w400,
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                spacing: 8.h,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // Row(
                  //   children: [
                  //     SvgPicture.asset("assets/icons/food/New.svg"),
                  //     Spacer(),
                  //     _RestaurantActions(),
                  //   ],
                  // ),
                  Row(
                    children: [
                      Text(
                        restaurant.vendorName,
                        style: AppTextStyles.titleMedium,
                      ),
                      Spacer(),
                      _RestaurantActions(),
                    ],
                  ),

                  Row(
                    spacing: 4.w,
                    children: [
                      Icon(Icons.star, size: 12.r, color: Colors.amber),

                      Text(
                        averageRating.toStringAsFixed(1),
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        '(${restaurant.reviewCount})',
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Container(
                        width: 5.r,
                        height: 5.r,
                        decoration: BoxDecoration(
                          color: AppColors.textPrimary,
                          shape: BoxShape.circle,
                        ),
                      ),

                      Expanded(
                        child: Text(
                          restaurant.deliveryTime ?? '30 mins',
                          style: AppTextStyles.caption.copyWith(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    restaurant.cuisines.map((c) => c).join(' | '),
                    style: AppTextStyles.caption,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Row(
                    children: [
                      if (firstOffer?.freedelivery == true)
                        DecoratedBox(
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 4.h,
                            ),
                            child: Row(
                              spacing: 4.w,
                              children: [
                                SvgPicture.asset('assets/icons/food/Free.svg'),
                                Text(
                                  "Free Delivery ",
                                  style: AppTextStyles.caption.copyWith(
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      if (firstOffer?.freedelivery != true &&
                          firstOffer?.deliveryofferValue != 0.0)
                        Row(
                          spacing: 4.w,
                          children: [
                            SvgPicture.asset('assets/icons/food/scooter.svg'),

                            Row(
                              children: [
                                SvgPicture.asset(
                                  'assets/icons/omr.svg',
                                  width: 8.w,
                                  height: 8.h,
                                  colorFilter: ColorFilter.mode(
                                    AppColors.textBody,
                                    BlendMode.srcIn,
                                  ),
                                ),
                                Text(
                                  " ${firstOffer?.deliveryofferValue}",
                                  style: AppTextStyles.inputLabel.copyWith(),
                                ),
                              ],
                            ),

                            if (firstOffer?.discountPercent != null)
                              DecoratedBox(
                                decoration: BoxDecoration(
                                  color: AppColors.info.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(100),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 8.w,
                                    vertical: 4.h,
                                  ),
                                  child: Row(
                                    spacing: 4.w,
                                    children: [
                                      SvgPicture.asset(
                                        'assets/icons/food/Offer.svg',
                                      ),
                                      Text(
                                        '${firstOffer!.discountPercent}% Discount',
                                        style: AppTextStyles.caption.copyWith(
                                          color: AppColors.textPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RestaurantActions extends StatelessWidget {
  const _RestaurantActions();

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_vert),
      iconSize: 20.r,
      padding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
        side: BorderSide(color: AppColors.border),
      ),
      color: AppColors.background,
      elevation: 0,
      onSelected: (value) {
        // TODO: handle actions
      },
      itemBuilder: (_) => [
        _buildItem(
          'similar',
          'assets/icons/food/Similar.svg',
          'Show similar restaurants',
        ),
        _buildItem(
          'favorite',
          'assets/icons/food/LikeA.svg',
          'Add to favorites',
        ),
        _buildItem(
          'hide',
          'assets/icons/food/Hide.svg',
          'Hide this restaurant',
        ),
      ],
    );
  }

  PopupMenuItem<String> _buildItem(String value, String icon, String label) {
    return PopupMenuItem<String>(
      value: value,

      child: Builder(
        builder: (context) => Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            spacing: 12.w,
            children: [
              SvgPicture.asset(
                icon,
                width: 22.r,
                height: 22.r,
                colorFilter: ColorFilter.mode(
                  AppColors.textPrimary,
                  BlendMode.srcIn,
                ),
              ),
              Text(
                label,
                style: AppTextStyles.bodyLarge.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
