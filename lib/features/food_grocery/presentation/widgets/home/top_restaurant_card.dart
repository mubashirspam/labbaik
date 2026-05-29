import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/theme/theme.dart';
import '../../../../../core/widgets/app_network_image.dart';
import '../../../../../core/router/route_path.dart';
import '../../../domain/entities/restaurant.dart';

class TopRestaurantCard extends StatelessWidget {
  final Restaurant restaurant;

  const TopRestaurantCard({super.key, required this.restaurant});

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

    return Padding(
      padding: EdgeInsets.only(right: AppSpacing.md),
      child: GestureDetector(
        onTap: () {
          context.push(RoutePath.restaurant(restaurant.id));
        },
        child: SizedBox(
          width: 130.w,
          child: Column(
            spacing: AppSpacing.xs,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SizedBox(
                  child: Stack(
                    children: [
                      AppNetworkImage(
                        url: imageUrl,
                        height: double.infinity,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        borderRadius: BorderRadius.circular(5.r),
                      ),

                      Opacity(
                        opacity: 0.70,
                        child: Container(
                          width: double.maxFinite,
                          height: double.maxFinite,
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

                      Positioned(
                        left: 8.w,
                        top: 8.h,
                        child: AppNetworkImage(
                          width: 40.w,
                          height: 40.h,
                          url: logoUrl,
                          fit: BoxFit.cover,
                          borderRadius: BorderRadius.circular(100),
                        ),
                      ),

                      if (firstOffer != null &&
                          firstOffer.discountPercent != null)
                        Positioned(
                          bottom: 8.h,
                          left: 8.w,
                          child: Column(
                            children: [
                              Text(
                                '${firstOffer.title}',
                                style: AppTextStyles.bodyLarge.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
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
              ),
              Text(
                restaurant.vendorName,
                style: AppTextStyles.titleMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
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
            ],
          ),
        ),
      ),
    );
  }
}
