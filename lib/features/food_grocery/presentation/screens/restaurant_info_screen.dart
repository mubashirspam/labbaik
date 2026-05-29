import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/theme.dart';
import '../widgets/restaurant/restaurant_info_delivery_table.dart';
import '../widgets/restaurant/restaurant_info_profile_section.dart';

class RestaurantInfoScreen extends StatelessWidget {
  const RestaurantInfoScreen({super.key});

  static const List<DeliveryOption> _deliveryOptions = [
    DeliveryOption(name: 'Express', timing: '10-20 mins', charges: 'OMR 0.080'),
    DeliveryOption(
      name: 'On-Demand',
      timing: '20-40 mins',
      charges: 'OMR 0.080',
    ),
    DeliveryOption(name: 'Scheduled', timing: 'Scheduled Time', charges: '-'),
    DeliveryOption(name: 'Takeaway', timing: 'Scheduled Time', charges: '-'),
    DeliveryOption(name: 'Drive Thru', timing: 'Scheduled Time', charges: '-'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: SvgPicture.asset(
            "assets/icons/Back.svg",
            width: 24.r,

            colorFilter: ColorFilter.mode(
              AppColors.textHeading,
              BlendMode.srcIn,
            ),
          ),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: SvgPicture.asset(
              "assets/icons/Share.svg",
              width: 18.r,
              colorFilter: ColorFilter.mode(
                AppColors.textHeading,
                BlendMode.srcIn,
              ),
            ),
            onPressed: () {},
          ),
          SizedBox(width: 4.w),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(bottom: 32.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RestaurantInfoProfileSection(
              name: 'Burger Bunker',
              cuisines: 'South Indian | Sweets, Chinese',
              address: 'JF23+9XR, Muscat, Oman',
              rating: 3.6,
              ratingCount: '1.2k Ratings',
              isOpenNow: true,
              closingTime: 'Closes 11:59 pm',
              minimumOrderValue: ' 0.080',
              weeklyHours: const [
                DayHours(
                  day: 'Monday',
                  slots: ['12:00 am - 1:00 am', '11:00 am - 11:59 pm'],
                ),
                DayHours(
                  day: 'Tuesday',
                  slots: ['12:00 am - 1:00 am', '11:00 am - 11:59 pm'],
                ),
                DayHours(
                  day: 'Wednesday',
                  slots: ['12:00 am - 1:00 am', '11:00 am - 11:59 pm'],
                ),
                DayHours(
                  day: 'Thursday',
                  slots: ['12:00 am - 1:00 am', '11:00 am - 11:59 pm'],
                  isToday: true,
                ),
                DayHours(
                  day: 'Friday',
                  slots: ['12:00 am - 1:00 am', '11:00 am - 11:59 pm'],
                ),
                DayHours(
                  day: 'Saturday',
                  slots: ['12:00 am - 1:00 am', '11:00 am - 11:59 pm'],
                ),
                DayHours(
                  day: 'Sunday',
                  slots: ['12:00 am - 1:00 am', '11:00 am - 11:59 pm'],
                ),
              ],
              onCallTap: () {},
              onDirectionTap: () {},
              onDiningPageTap: () {},
            ),

            RestaurantInfoDeliveryTable(options: _deliveryOptions),

            _PaymentMethodsSection(),

            _ExperienceSection(),

            _LegalDetailsSection(),
            SizedBox(height: 20.h),
            _TermsOfServiceText(),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }
}

// ─── Payment Methods ─────────────────────────────────────────────────────────

class _PaymentMethodsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Payment Methods', style: AppTextStyles.titleMedium),
          SizedBox(height: 10.h),
          _PaymentRow(
            icon: Icons.credit_card_outlined,
            label: 'Online, Cash on Delivery (COD), etc',
          ),
          Divider(
            color: AppColors.border.withValues(alpha: 0.7),
            height: 1,
            thickness: 1,
          ),
          _LabbaikiSinceRow(),
          Divider(
            color: AppColors.border.withValues(alpha: 0.7),
            height: 1,
            thickness: 1,
          ),
        ],
      ),
    );
  }
}

class _PaymentRow extends StatelessWidget {
  final IconData icon;
  final String label;

  const _PaymentRow({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 14.h),
      child: Row(
        children: [
          Icon(icon, size: 22.r, color: AppColors.textBody),
          SizedBox(width: 16.w),
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.textHeading,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LabbaikiSinceRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 14.h),
      child: Row(
        children: [
          SvgPicture.asset(
            'assets/icons/Logo.svg',
            width: 24.r,
            height: 18.r,
            colorFilter: ColorFilter.mode(AppColors.primary, BlendMode.srcIn),
          ),
          SizedBox(width: 16.w),
          Text(
            'Live on Labbaik Since 2024',
            style: AppTextStyles.bodyLarge.copyWith(
              color: AppColors.textHeading,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Experience ──────────────────────────────────────────────────────────────

class _ExperienceSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.screenH,
      ).copyWith(top: AppSpacing.contentSpacing),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10.h,
        children: [
          Text(
            'Had a bad experience here?',
            style: AppTextStyles.titleSmall.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.textHeading,
            ),
          ),

          InkWell(
            onTap: () {},
            borderRadius: BorderRadius.circular(AppSpacing.chipRadius),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Hide this restaurant',
                      style: AppTextStyles.bodyLarge.copyWith(
                        color: AppColors.textBody,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.chevron_right,
                    color: AppColors.textBody,
                    size: 20.r,
                  ),
                ],
              ),
            ),
          ),
          Divider(
            color: AppColors.border.withValues(alpha: 0.7),
            height: 10.h,
            thickness: 1,
          ),
        ],
      ),
    );
  }
}

// ─── Legal Details ───────────────────────────────────────────────────────────

class _LegalDetailsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.screenH,
      ).copyWith(top: 20.h),
      child: Column(
        children: [
          _LegalRow(label: 'Legal Name:', value: 'VINOUS'),
          SizedBox(height: 20.h),
          _LegalRow(label: 'VAT Number:', value: '44XXXXXXX6660MIZN'),
          SizedBox(height: 20.h),
          _LegalRow(label: 'CR No:', value: '5124651GYJ767'),
          SizedBox(height: 20.h),
          Divider(
            color: AppColors.border.withValues(alpha: 0.7),
            height: 1,
            thickness: 1,
          ),
        ],
      ),
    );
  }
}

class _LegalRow extends StatelessWidget {
  final String label;
  final String value;

  const _LegalRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textBody),
        ),
        const Spacer(),
        Text(
          value,
          style: AppTextStyles.bodyLarge.copyWith(
            color: AppColors.textHeading,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

// ─── Terms of Service ─────────────────────────────────────────────────────────

class _TermsOfServiceText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
      child: RichText(
        text: TextSpan(
          style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textBody),
          children: [
            const TextSpan(text: 'Please review the terms of service for '),
            TextSpan(
              text: 'Labbaik',
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.textHeading,
                fontWeight: FontWeight.w700,
              ),
            ),
            const TextSpan(text: ' '),
            WidgetSpan(
              alignment: PlaceholderAlignment.baseline,
              baseline: TextBaseline.alphabetic,
              child: GestureDetector(
                onTap: () {},
                child: Text(
                  'Here',
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
