import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/theme.dart';
import '../widgets/restaurant/rating_info_bottom_sheet.dart';
import '../widgets/restaurant/review_card.dart';
import '../widgets/restaurant/review_filter_bar.dart';

class RestaurantReviewScreen extends StatefulWidget {
  const RestaurantReviewScreen({super.key});

  @override
  State<RestaurantReviewScreen> createState() => _RestaurantReviewScreenState();
}

class _RestaurantReviewScreenState extends State<RestaurantReviewScreen> {
  ReviewSortOption _selectedSort = ReviewSortOption.relevance;
  bool _showSortDropdown = false;
  bool _verifiedOnly = false;
  final Set<String> _helpfulVoted = {};

  final _sortButtonKey = GlobalKey();
  OverlayEntry? _sortOverlayEntry;

  static const List<ReviewItem> _reviews = [
    ReviewItem(
      id: '1',
      userName: 'Abdul Kadhir',
      rating: 3.6,
      reviewText: 'Below average meals with small quantity of vegetables',
      timeAgo: '7 Days Ago',
      isVerified: true,
    ),
    ReviewItem(
      id: '2',
      userName: 'Mariya Khan',
      rating: 2.2,
      reviewText:
          'Packaging was neat, but the delivery took a bit longer than expected',
      timeAgo: '7 Days Ago',
      isVerified: true,
      isHelpfulVoted: true,
    ),
    ReviewItem(
      id: '3',
      userName: 'Mohammed Sidique',
      rating: 1.9,
      reviewText:
          'Nice presentation! Quantity could be more, but the taste made up for it.',
      timeAgo: '7 Days Ago',
      isVerified: true,
      restaurantReply: RestaurantReply(
        restaurantName: 'Burger Bunker',
        location: 'Mall of Oman, Level 3, Muscat 11...',
        text:
            "Thanks so much for your valuable feedback! We're happy you enjoyed the food and presentation. We'll work on improving delivery time. Your support motivates us every....",
      ),
    ),
  ];

  List<ReviewItem> get _filteredReviews {
    if (_verifiedOnly) return _reviews.where((r) => r.isVerified).toList();
    return _reviews;
  }

  void _onSortTap() {
    if (_showSortDropdown) {
      _dismissSortDropdown();
    } else {
      _showSortOverlay();
    }
  }

  void _showSortOverlay() {
    final renderBox =
        _sortButtonKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final offset = renderBox.localToGlobal(Offset.zero);
    final size = renderBox.size;

    setState(() => _showSortDropdown = true);

    _sortOverlayEntry = OverlayEntry(
      builder: (context) => Stack(
        children: [
          // Dismiss barrier
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _dismissSortDropdown,
              child: const SizedBox.expand(),
            ),
          ),
          // Dropdown positioned below the Sort by button
          Positioned(
            top: offset.dy + size.height + 8.h,
            left: offset.dx,
            child: Material(
              color: Colors.transparent,
              child: ReviewSortDropdown(
                selected: _selectedSort,
                onSelect: _onSortSelected,
              ),
            ),
          ),
        ],
      ),
    );

    Overlay.of(context).insert(_sortOverlayEntry!);
  }

  void _dismissSortDropdown() {
    _sortOverlayEntry?.remove();
    _sortOverlayEntry = null;
    if (mounted) setState(() => _showSortDropdown = false);
  }

  void _onSortSelected(ReviewSortOption option) {
    setState(() => _selectedSort = option);
    _dismissSortDropdown();
  }

  void _toggleHelpful(String id) {
    setState(() {
      if (_helpfulVoted.contains(id)) {
        _helpfulVoted.remove(id);
      } else {
        _helpfulVoted.add(id);
      }
    });
  }

  @override
  void dispose() {
    _sortOverlayEntry?.remove();
    _sortOverlayEntry = null;
    super.dispose();
  }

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
        child: Column(
          children: [
            // ── Profile & rating header ──────────────────────────────
            _ReviewScreenHeader(
              name: 'Burger Bunker',
              cuisines: 'South Indian | Sweets, Chinese',
              logoImageUrl: null,
            ),
            // ── Filter chips ─────────────────────────────────────────
            ReviewFilterBar(
              sortButtonKey: _sortButtonKey,
              selectedSort: _selectedSort,
              sortDropdownVisible: _showSortDropdown,
              verifiedOnly: _verifiedOnly,
              onFilterTap: () {},
              onSortTap: _onSortTap,
              onVerifiedToggle: () =>
                  setState(() => _verifiedOnly = !_verifiedOnly),
            ),

            // ── Reviews list ──────────────────────────────────────────
            ..._filteredReviews.map(
              (review) => ReviewCard(
                review: review,
                isHelpfulVoted:
                    review.isHelpfulVoted || _helpfulVoted.contains(review.id),
                onHelpfulTap: () => _toggleHelpful(review.id),
              ),
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}

// ─── Profile + Rating header ──────────────────────────────────────────────────

class _ReviewScreenHeader extends StatelessWidget {
  final String name;
  final String cuisines;
  final String? logoImageUrl;

  const _ReviewScreenHeader({
    required this.name,
    required this.cuisines,
    this.logoImageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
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
                    ? ClipOval(
                        child: Image.network(logoImageUrl!, fit: BoxFit.cover),
                      )
                    : Icon(
                        Icons.restaurant,
                        color: AppColors.textBody,
                        size: 20.r,
                      ),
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
          ),
          SizedBox(height: 10.h),
          Text(
            'JF23+9XR, Muscat, Oman',
            style: AppTextStyles.bodyLarge.copyWith(
              color: AppColors.textHeading,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 14.h),
          Divider(
            height: 1,
            thickness: 1,
            color: AppColors.border.withValues(alpha: 0.7),
          ),
          SizedBox(height: 12.h),

          Row(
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
                      '3.6',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () => RatingInfoBottomSheet.show(context),
                child: Text(
                  'How are ratings calculated?',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textBody,
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              GestureDetector(
                onTap: () => RatingInfoBottomSheet.show(context),
                child: Icon(
                  Icons.info_outline_rounded,
                  size: 18.r,
                  color: AppColors.textBody,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
        ],
      ),
    );
  }
}
