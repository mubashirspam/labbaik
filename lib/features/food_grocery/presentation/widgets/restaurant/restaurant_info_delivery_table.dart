import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/theme/theme.dart';

class DeliveryOption {
  final String name;
  final String timing;
  final String charges;

  const DeliveryOption({
    required this.name,
    required this.timing,
    required this.charges,
  });
}

class RestaurantInfoDeliveryTable extends StatelessWidget {
  final List<DeliveryOption> options;

  const RestaurantInfoDeliveryTable({super.key, required this.options});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Delivery Details', style: AppTextStyles.titleMedium),
          SizedBox(height: 16.h),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              children: [
                _TableHeader(),
                ...options.asMap().entries.map((entry) {
                  return Column(
                    children: [
                      Divider(height: 1, thickness: 1, color: AppColors.border),
                      _TableRow(option: entry.value),
                    ],
                  );
                }),
              ],
            ),
          ),
          SizedBox(height: 24.h),
        ],
      ),
    );
  }
}

class _TableHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Text(
              'Option',
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textHeading,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            flex: 4,
            child: Text(
              'Timing',
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textHeading,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              'Charges',
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textHeading,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}

class _TableRow extends StatelessWidget {
  final DeliveryOption option;

  const _TableRow({required this.option});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Text(option.name, style: AppTextStyles.bodySmall),
          ),
          Expanded(
            flex: 4,
            child: Text(
              option.timing,
              style: AppTextStyles.bodySmall,
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: 3,
            child: option.charges.contains('OMR')
                ? Text.rich(
                    TextSpan(
                      children: [
                        WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: SvgPicture.asset(
                            "assets/icons/omr.svg",
                            width: 16.w,
                            colorFilter: const ColorFilter.mode(
                              AppColors.textBody,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                        TextSpan(
                          text:
                              ' ${option.charges.replaceAll('OMR ', '').replaceAll('OMR', '')}',
                          style: AppTextStyles.bodySmall,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.right,
                  )
                : Text(
                    option.charges,
                    style: AppTextStyles.bodySmall,
                    textAlign: TextAlign.right,
                  ),
          ),
        ],
      ),
    );
  }
}
