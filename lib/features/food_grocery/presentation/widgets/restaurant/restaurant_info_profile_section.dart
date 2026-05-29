import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/theme/theme.dart';

class DayHours {
  final String day;
  final List<String> slots;
  final bool isToday;

  const DayHours({
    required this.day,
    required this.slots,
    this.isToday = false,
  });
}

class RestaurantInfoProfileSection extends StatelessWidget {
  final String name;
  final String cuisines;
  final String address;
  final double rating;
  final String ratingCount;
  final bool isOpenNow;
  final String closingTime;
  final String minimumOrderValue;
  final String? logoImageUrl;
  final List<DayHours>? weeklyHours;
  final VoidCallback? onCallTap;
  final VoidCallback? onDirectionTap;
  final VoidCallback? onDiningPageTap;

  const RestaurantInfoProfileSection({
    super.key,
    required this.name,
    required this.cuisines,
    required this.address,
    required this.rating,
    required this.ratingCount,
    required this.isOpenNow,
    required this.closingTime,
    required this.minimumOrderValue,
    this.logoImageUrl,
    this.weeklyHours,
    this.onCallTap,
    this.onDirectionTap,
    this.onDiningPageTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
      child: Column(
        spacing: AppSpacing.md,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ProfileHeader(
            name: name,
            cuisines: cuisines,
            logoImageUrl: logoImageUrl,
          ),

          Text(
            address,
            style: AppTextStyles.bodyLarge.copyWith(
              color: AppColors.textHeading,
              fontWeight: FontWeight.w500,
            ),
          ),
          _RatingRow(rating: rating, ratingCount: ratingCount),

          _ActionButtonsRow(
            onCallTap: onCallTap ?? () {},
            onDirectionTap: onDirectionTap ?? () {},
            onDiningPageTap: onDiningPageTap ?? () {},
          ),

          _OpenStatusExpansionRow(
            isOpenNow: isOpenNow,
            closingTime: closingTime,
            weeklyHours: weeklyHours,
          ),
          Divider(
            color: AppColors.border.withValues(alpha: 0.7),
            height: 1,
            thickness: 1,
          ),
          _MinimumOrderRow(value: minimumOrderValue),
          Divider(
            color: AppColors.border.withValues(alpha: 0.7),
            height: 1,
            thickness: 1,
          ),
          SizedBox(height: 8.h),
        ],
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  final String name;
  final String cuisines;
  final String? logoImageUrl;

  const _ProfileHeader({
    required this.name,
    required this.cuisines,
    this.logoImageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40.r,
          height: 40.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.surface,
            border: Border.all(color: AppColors.border),
          ),
          child: logoImageUrl != null
              ? ClipOval(child: Image.network(logoImageUrl!, fit: BoxFit.cover))
              : Icon(Icons.restaurant, color: AppColors.textBody, size: 20.r),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: AppTextStyles.heading3,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 4.h),
              Text(
                cuisines,
                style: AppTextStyles.bodyLarge.copyWith(
                  color: AppColors.textBody,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RatingRow extends StatelessWidget {
  final double rating;
  final String ratingCount;

  const _RatingRow({required this.rating, required this.ratingCount});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .only(bottom: 10.h),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 5.h),

            decoration: BoxDecoration(
              color: const Color(0xFF6D9E1B),
              borderRadius: BorderRadius.circular(5.r),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.star, color: Colors.white, size: 11.r),
                SizedBox(width: 4.w),
                Text(
                  rating.toStringAsFixed(1),
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 10.w),
          Text(
            ratingCount,
            style: AppTextStyles.bodyLarge.copyWith(
              color: AppColors.textHeading,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButtonsRow extends StatelessWidget {
  final VoidCallback onCallTap;
  final VoidCallback onDirectionTap;
  final VoidCallback onDiningPageTap;

  const _ActionButtonsRow({
    required this.onCallTap,
    required this.onDirectionTap,
    required this.onDiningPageTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _CircleActionButton(
          icon: SvgPicture.asset('assets/icons/food/Call.svg'),
          onTap: onCallTap,
        ),
        SizedBox(width: 10.w),
        _CircleActionButton(
          icon: SvgPicture.asset('assets/icons/food/Direction.svg'),
          onTap: onDirectionTap,
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: GestureDetector(
            onTap: onDiningPageTap,
            child: Container(
              height: 48.h,
              decoration: BoxDecoration(
                border: Border.all(
                  color: AppColors.textBody.withValues(alpha: 0.5),
                ),
                borderRadius: BorderRadius.circular(45.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 20.w,
                children: [
                  SvgPicture.asset('assets/icons/food/Dining.svg'),
                  Text(
                    'View Dining Page',
                    style: AppTextStyles.bodyLarge.copyWith(
                      color: AppColors.textHeading,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _CircleActionButton extends StatelessWidget {
  final Widget icon;
  final VoidCallback onTap;

  const _CircleActionButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: icon,
      style: IconButton.styleFrom(
        fixedSize: Size(48.w, 48.h),
        side: BorderSide(color: AppColors.textBody.withValues(alpha: 0.5)),
      ),
    );
  }
}

class _OpenStatusExpansionRow extends StatefulWidget {
  final bool isOpenNow;
  final String closingTime;
  final List<DayHours>? weeklyHours;

  const _OpenStatusExpansionRow({
    required this.isOpenNow,
    required this.closingTime,
    this.weeklyHours,
  });

  @override
  State<_OpenStatusExpansionRow> createState() =>
      _OpenStatusExpansionRowState();
}

class _OpenStatusExpansionRowState extends State<_OpenStatusExpansionRow>
    with SingleTickerProviderStateMixin {
  bool _expanded = false;
  late final AnimationController _controller;
  late final Animation<double> _chevronTurn;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _chevronTurn = Tween<double>(
      begin: 0.0,
      end: 0.5,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() => _expanded = !_expanded);
    _expanded ? _controller.forward() : _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final hasHours =
        widget.weeklyHours != null && widget.weeklyHours!.isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: hasHours ? _toggle : null,
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 5.h),
            child: Row(
              children: [
                Icon(
                  Icons.access_time_outlined,
                  size: 18.r,
                  color: AppColors.textBody,
                ),
                SizedBox(width: 12.w),
                Text(
                  widget.isOpenNow ? 'Open Now' : 'Closed',
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: widget.isOpenNow
                        ? const Color(0xFF1F9952)
                        : AppColors.error,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(width: 6.w),
                Text(
                  '\u2022 ${widget.closingTime}',
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: AppColors.textHeading,
                  ),
                ),
                const Spacer(),
                if (hasHours)
                  RotationTransition(
                    turns: _chevronTurn,
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: AppColors.textHeading,
                      size: 20.r,
                    ),
                  ),
              ],
            ),
          ),
        ),
        if (_expanded && hasHours) ...[
          SizedBox(height: 8.h),
          ...widget.weeklyHours!.map((dayHours) => _DayHoursRow(dayHours)),
          SizedBox(height: 4.h),
        ],
      ],
    );
  }
}

class _DayHoursRow extends StatelessWidget {
  final DayHours dayHours;

  const _DayHoursRow(this.dayHours);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 90.w,
            child: Text(
              dayHours.day,
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.textBody,
                fontWeight: dayHours.isToday
                    ? FontWeight.w700
                    : FontWeight.w400,
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: dayHours.slots
                  .map(
                    (slot) => Text(
                      slot,
                      style: AppTextStyles.bodyLarge.copyWith(
                        color: AppColors.textHeading,
                        fontWeight: dayHours.isToday
                            ? FontWeight.w700
                            : FontWeight.w400,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _MinimumOrderRow extends StatelessWidget {
  final String value;

  const _MinimumOrderRow({required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.h),
      child: Row(
        children: [
          Icon(
            Icons.room_service_outlined,
            size: 18.r,
            color: AppColors.textBody,
          ),
          SizedBox(width: 12.w),
          RichText(
            text: TextSpan(
              text: 'Minimum Order Value ',
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.textHeading,
              ),
              children: [
                WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: SvgPicture.asset(
                    "assets/icons/omr.svg",
                    width: 17.w,

                    colorFilter: ColorFilter.mode(
                      AppColors.primary,
                      BlendMode.srcIn,
                    ),
                  ),
                ),

                TextSpan(
                  text: value,
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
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
