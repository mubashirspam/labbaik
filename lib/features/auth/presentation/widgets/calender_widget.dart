import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

Future<DateTime?> showAppCalendar({
  required BuildContext context,
  required DateTime initialDate,
}) {
  return showDialog<DateTime>(
    context: context,
    builder: (context) {
      return Dialog(
        backgroundColor: AppColors.transparent,
        insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
        child: CalendarDialog(initialDate: initialDate),
      );
    },
  );
}

class CalendarDialog extends StatefulWidget {
  final DateTime initialDate;

  const CalendarDialog({super.key, required this.initialDate});

  @override
  State<CalendarDialog> createState() => _CalendarDialogState();
}

class _CalendarDialogState extends State<CalendarDialog> {
  late DateTime _selectedDate;
  late DateTime _currentMonth;
  bool _isSelectingYear = false;

  static const _months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
  static const _shortMonths = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  static const _shortDays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate;
    _currentMonth = DateTime(_selectedDate.year, _selectedDate.month);
  }

  String _formatHeaderDate(DateTime date) {
    final dayName = _shortDays[date.weekday - 1];
    final monthName = _shortMonths[date.month - 1];
    return '$dayName, $monthName ${date.day}';
  }

  void _changeMonth(int increment) {
    setState(() {
      _currentMonth = DateTime(
        _currentMonth.year,
        _currentMonth.month + increment,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 330.w,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor,
            blurRadius: 15.r,
            offset: Offset(0, 5.h),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [_buildHeader(), _buildBody(), _buildActions()],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      color: AppColors.primary,
      padding: EdgeInsets.only(
        left: 24.w,
        top: 20.h,
        bottom: 20.h,
        right: 24.w,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                _isSelectingYear = true;
              });
            },
            child: Text(
              _selectedDate.year.toString(),
              style: AppTextStyles.titleMedium.copyWith(
                color: AppColors.textOnPrimary.withValues(
                  alpha: _isSelectingYear ? 1.0 : 0.7,
                ),
                fontSize: 15.sp,
                letterSpacing: 0.5,
              ),
            ),
          ),
          SizedBox(height: 2.h),
          GestureDetector(
            onTap: () {
              setState(() {
                _isSelectingYear = false;
              });
            },
            child: Text(
              _formatHeaderDate(_selectedDate),
              style: AppTextStyles.heading1.copyWith(
                color: AppColors.textOnPrimary.withValues(
                  alpha: !_isSelectingYear ? 1.0 : 0.7,
                ),
                fontWeight: FontWeight.bold,
                fontSize: 34.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (_isSelectingYear) {
      return Container(
        height: 280.h,
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16.r),
            topRight: Radius.circular(16.r),
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Theme(
          data: Theme.of(context).copyWith(
            colorScheme: AppColors.lightColorScheme,
          ),
          child: YearPicker(
            firstDate: DateTime(DateTime.now().year - 100),
            lastDate: DateTime(DateTime.now().year + 50),
            selectedDate: _selectedDate,
            onChanged: (DateTime dateTime) {
              setState(() {
                _selectedDate = DateTime(
                  dateTime.year,
                  _selectedDate.month,
                  _selectedDate.day,
                );
                _currentMonth = DateTime(
                  dateTime.year,
                  _currentMonth.month,
                );
                _isSelectingYear = false;
              });
            },
          ),
        ),
      );
    }

    final int daysInMonth = DateTime(
      _currentMonth.year,
      _currentMonth.month + 1,
      0,
    ).day;
    final int firstDayWeekday = DateTime(
      _currentMonth.year,
      _currentMonth.month,
      1,
    ).weekday;

    final int startOffset = firstDayWeekday == 7 ? 0 : firstDayWeekday;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  icon: const Icon(
                    Icons.chevron_left,
                    color: AppColors.textHeading,
                  ),
                  onPressed: () => _changeMonth(-1),
                ),
              ),
              Text(
                '${_months[_currentMonth.month - 1]} ${_currentMonth.year}',
                style: AppTextStyles.titleMedium.copyWith(fontSize: 15.sp),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  icon: const Icon(
                    Icons.chevron_right,
                    color: AppColors.textBody,
                  ),
                  onPressed: () => _changeMonth(1),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),

          GridView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              childAspectRatio: 1.1,
            ),
            itemCount: 7 + startOffset + daysInMonth,
            itemBuilder: (context, index) {
              return _buildGridItem(index, startOffset, daysInMonth);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildGridItem(int index, int startOffset, int daysInMonth) {
    const daysOfWeek = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];

    if (index < 7) {
      return Center(
        child: Text(
          daysOfWeek[index],
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textHint,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }

    final dayIndex = index - 7;

    if (dayIndex < startOffset || dayIndex >= startOffset + daysInMonth) {
      return const SizedBox();
    }

    final day = dayIndex - startOffset + 1;
    final isSelected =
        _selectedDate.year == _currentMonth.year &&
        _selectedDate.month == _currentMonth.month &&
        _selectedDate.day == day;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedDate = DateTime(
            _currentMonth.year,
            _currentMonth.month,
            day,
          );
        });
      },
      child: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 34.w,
          height: 34.w,
          decoration: isSelected
              ? const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                )
              : null,
          alignment: Alignment.center,
          child: Text(
            day.toString(),
            style: isSelected
                ? AppTextStyles.titleMedium.copyWith(
                    color: AppColors.textOnPrimary,
                    fontSize: 15.sp,
                  )
                : AppTextStyles.bodyLarge.copyWith(
                    color: AppColors.textHeading,
                    fontSize: 15.sp,
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildActions() {
    return ColoredBox(
      color: AppColors.background,
      child: Padding(
        padding: EdgeInsets.only(right: 8.w, bottom: 8.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: TextButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              ),
              child: Text(
                'CANCEL',
                style: AppTextStyles.buttonText.copyWith(
                  color: AppColors.textHint,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context, _selectedDate);
              },
              style: TextButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              ),
              child: Text(
                'OK',
                style: AppTextStyles.buttonText.copyWith(letterSpacing: 0.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
