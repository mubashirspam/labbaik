import 'dart:async';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:labbaik/core/router/route_path.dart';
import 'package:labbaik/core/theme/theme.dart';
import 'package:labbaik/core/widgets/app_network_image.dart';
import '../../domain/entities/entities.dart';
import '../providers/services_provider.dart';
import 'service_grid_shimmer.dart';

enum ServiceGridMode { home, allCategories }

class ServiceGridWidget extends ConsumerWidget {
  final ServiceGridMode mode;

  const ServiceGridWidget({super.key, this.mode = ServiceGridMode.home});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(servicesProvider);

    if (state.isLoading) {
      return ServiceGridShimmer(mode: mode);
    }

    if (state.isError) {
      return _ErrorState(
        message: state.errorMessage,
        onRetry: () => ref.read(servicesProvider.notifier).refresh(),
      );
    }

    if (state.isEmpty) {
      return const _EmptyState();
    }

    final services = mode == ServiceGridMode.home
        ? state.services
        : state.allServices;

    return _StaggeredServiceGrid(services: services, mode: mode);
  }
}

class _StaggeredServiceGrid extends StatelessWidget {
  final List<Service> services;
  final ServiceGridMode mode;

  const _StaggeredServiceGrid({required this.services, required this.mode});

  @override
  Widget build(BuildContext context) {
    final gap = AppSpacing.sm;

    if (mode == ServiceGridMode.home) {
      return _HomeStaggeredGrid(services: services, gap: gap);
    } else {
      return _AllCategoriesGrid(services: services, gap: gap);
    }
  }
}

class _HomeStaggeredGrid extends StatelessWidget {
  final List<Service> services;
  final double gap;

  const _HomeStaggeredGrid({required this.services, required this.gap});

  @override
  Widget build(BuildContext context) {
    final s = services;
    final double tallH = 125.h;
    final double shortH = 125.h;

    return Column(
      children: [
        if (s.isNotEmpty) ...[
          SizedBox(
            height: tallH,
            child: Row(
              children: [
                Expanded(child: _ServiceCard(service: s[0])),
                SizedBox(width: gap),
                Expanded(
                  child: s.length > 1
                      ? _ServiceCard(service: s[1])
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
          SizedBox(height: gap),
        ],

        if (s.length > 2) ...[
          SizedBox(
            height: shortH,
            child: Row(
              children: [
                Expanded(flex: 2, child: _ServiceCard(service: s[2])),
                SizedBox(width: gap),
                Expanded(
                  child: s.length > 3
                      ? _ViewAllCard()
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
          SizedBox(height: gap),
        ],

        if (s.length > 3) ...[
          SizedBox(
            height: tallH,
            child: Row(
              children: [
                Expanded(child: _ServiceCard(service: s[3])),
                SizedBox(width: gap),
                Expanded(
                  child: s.length > 4
                      ? _ServiceCard(service: s[4])
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
          SizedBox(height: gap),
        ],

        if (s.length > 5)
          SizedBox(
            height: tallH,
            child: Row(
              children: [
                Expanded(flex: 2, child: _ServiceCard(service: s[5])),
                SizedBox(width: gap),
                Expanded(
                  child: s.length > 6
                      ? _ServiceCard(service: s[6])
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _AllCategoriesGrid extends StatelessWidget {
  final List<Service> services;
  final double gap;

  const _AllCategoriesGrid({required this.services, required this.gap});

  @override
  Widget build(BuildContext context) {
    final double rowH = 125.h;
    final List<Widget> rows = [];

    int i = 0;
    int blockIndex = 0;

    while (i < services.length) {
      final isWideRow = blockIndex % 2 == 1;

      if (isWideRow) {
        final left = services[i];
        final right = (i + 1 < services.length) ? services[i + 1] : null;

        rows.add(
          SizedBox(
            height: rowH,
            child: Row(
              children: [
                Expanded(flex: 2, child: _ServiceCard(service: left)),
                if (right != null) SizedBox(width: gap),
                right != null
                    ? Expanded(child: _ServiceCard(service: right))
                    : const SizedBox.shrink(),
              ],
            ),
          ),
        );
        i += 2;
      } else {
        final left = services[i];
        final right = (i + 1 < services.length) ? services[i + 1] : null;

        rows.add(
          SizedBox(
            height: rowH,
            child: Row(
              children: [
                Expanded(child: _ServiceCard(service: left)),
                SizedBox(width: gap),
                Expanded(
                  child: right != null
                      ? _ServiceCard(service: right)
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        );
        i += 2;
      }

      blockIndex++;
      if (i < services.length) rows.add(SizedBox(height: gap));
    }

    return Column(children: rows);
  }
}

class _ServiceCard extends StatelessWidget {
  final Service service;

  const _ServiceCard({required this.service});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
       
        if (service.id == '6888a33565bf5efd48c6ad57') {
          context.go(RoutePath.foodAndGrocery(1));
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.inputBackground,
          borderRadius: .circular(15.r),
        ),
        padding: EdgeInsets.all(12.w),
        child: Column(
          mainAxisAlignment: .spaceBetween,
          crossAxisAlignment: .start,
          spacing: 5.w,
          children: [
            Wrap(
              spacing: 4.w,
              crossAxisAlignment: .center,
              children: [
                Text(
                  service.serviceName,
                  style: AppTextStyles.titleMedium.copyWith(height: 1.2),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (service.tabLabel?.toLowerCase() == 'coming soon') ...[
                  SvgPicture.asset(
                    'assets/icons/home/soonTag.svg',
                    width: 30.w,
                  ),
                ] else if (service.tabLabel?.toLowerCase() == 'new') ...[
                  SvgPicture.asset('assets/icons/home/newTag.svg', width: 24.w),
                ],
              ],
            ),
            _AnimatedOfferDelivery(
              offerProvider: service.serviceOfferProvider,
              deliveryTime: service.serviceDeliveryTime,
            ),
            Expanded(
              child: SizedBox(
                child: Row(
                  mainAxisAlignment: .end,
                  crossAxisAlignment: .center,
                  children: [
                    AppNetworkImage(
                      url: service.serviceImage,
                      fit: BoxFit.cover,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

final _offerDeliveryToggleProvider = StreamProvider.autoDispose((ref) {
  return Stream.periodic(const Duration(seconds: 2), (count) => count % 2 == 0);
});

class _AnimatedOfferDelivery extends ConsumerWidget {
  final String? offerProvider;
  final String? deliveryTime;

  const _AnimatedOfferDelivery({this.offerProvider, this.deliveryTime});

  bool _canParseOffer(String? offer) {
    if (offer == null || offer.isEmpty) return false;
    final parts = offer.split(' ');
    return parts.length >= 2;
  }

  bool _canParseDelivery(String? delivery) {
    if (delivery == null || delivery.isEmpty) return false;
    final match = RegExp(r'(\d+)').firstMatch(delivery);
    return match != null;
  }

  Widget? _buildOfferText(String offer) {
    final parts = offer.split(' ');
    if (parts.length < 2) return null;

    final prefix = parts[0];
    final percentage = parts.length > 1 ? parts[1] : '';
    final suffix = parts.length > 2 ? parts.sublist(2).join(' ') : '';

    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: '$prefix ',
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textHeading,
              fontWeight: FontWeight.w600,
            ),
          ),
          TextSpan(
            text: percentage,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (suffix.isNotEmpty)
            TextSpan(
              text: ' $suffix',
              style: AppTextStyles.bodySmall.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
        ],
      ),
    );
  }

  Widget? _buildDeliveryText(String delivery) {
    final match = RegExp(r'(\d+)').firstMatch(delivery);
    if (match == null) return null;

    final number = match.group(1)!;
    final remaining = delivery.substring(match.end).trim();

    return Row(
      children: [
        SvgPicture.asset('assets/icons/Spark.svg', height: 10.w),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: number,
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textHeading,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (remaining.isNotEmpty)
                TextSpan(
                  text: ' $remaining',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textBody,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasOffer = _canParseOffer(offerProvider);
    final hasDelivery = _canParseDelivery(deliveryTime);

    if (!hasOffer && !hasDelivery) {
      return const SizedBox.shrink();
    }

    if (hasOffer && !hasDelivery) {
      return _buildOfferText(offerProvider!) ?? const SizedBox.shrink();
    }
    if (!hasOffer && hasDelivery) {
      return _buildDeliveryText(deliveryTime!) ?? const SizedBox.shrink();
    }

    final toggleAsync = ref.watch(_offerDeliveryToggleProvider);

    return toggleAsync.when(
      data: (showOffer) {
        final currentWidget = showOffer
            ? _buildOfferText(offerProvider!)
            : _buildDeliveryText(deliveryTime!);

        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: currentWidget ?? const SizedBox.shrink(),
        );
      },
      loading: () => _buildOfferText(offerProvider!) ?? const SizedBox.shrink(),
      error: (_, _) =>
          _buildOfferText(offerProvider!) ?? const SizedBox.shrink(),
    );
  }
}

class _ViewAllCard extends StatelessWidget {
  const _ViewAllCard();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(RoutePath.categories),
      child: Container(
        padding: EdgeInsets.all(15.r),
        decoration: BoxDecoration(
          color: AppColors.textHeading,
          borderRadius: .circular(12.r),
        ),
        child: Column(
          mainAxisAlignment: .spaceBetween,
          crossAxisAlignment: .start,
          children: [
            Text(
              'View all \nCategory',
              style: AppTextStyles.titleSmall.copyWith(
                color: Colors.white,
                height: 1.3,
              ),
              textAlign: TextAlign.start,
            ),

            Align(
              alignment: Alignment.bottomRight,
              child: Transform.rotate(
                angle: 180 * 3.14159 / 180,
                child: SvgPicture.asset(
                  'assets/icons/Back.svg',
                  colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
                  width: 22.r,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String? message;
  final VoidCallback onRetry;

  const _ErrorState({this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: AppColors.errorLight,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        children: [
          Icon(Icons.error_outline, size: 48.r, color: AppColors.error),
          SizedBox(height: 12.h),
          Text(
            'Failed to load services',
            style: AppTextStyles.bodyLarge.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            message ?? 'Something went wrong',
            style: AppTextStyles.bodySmall.copyWith(color: AppColors.textBody),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16.h),
          ElevatedButton.icon(
            onPressed: onRetry,
            icon: Icon(Icons.refresh, size: 18.r),
            label: const Text('Retry'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        children: [
          Icon(Icons.inbox_outlined, size: 48.r, color: AppColors.textBody),
          SizedBox(height: 12.h),
          Text(
            'No services available',
            style: AppTextStyles.bodyLarge.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Check back later for new services',
            style: AppTextStyles.bodySmall.copyWith(color: AppColors.textBody),
          ),
        ],
      ),
    );
  }
}
