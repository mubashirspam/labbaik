import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sliver_tools/sliver_tools.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:labbaik/features/widgets/serch_bar.dart';
import '../../../../core/theme/theme.dart';
import '../widgets/widgets.dart';

class RestaurantScreen extends ConsumerStatefulWidget {
  final String restaurantId;
  const RestaurantScreen({super.key, required this.restaurantId});
  @override
  ConsumerState<RestaurantScreen> createState() => _RestaurantScreenState();
}

enum AppBarState { initial, named, search }

class _RestaurantScreenState extends ConsumerState<RestaurantScreen> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _searchBarKey = GlobalKey();
  double _searchBarThreshold = 0;
  AppBarState _appBarState = AppBarState.initial;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) => _measureThreshold());
  }

  void _measureThreshold() {
    final ctx = _searchBarKey.currentContext;
    if (ctx == null) return;
    final renderObject = ctx.findRenderObject();
    if (renderObject == null) return;
    final viewport = RenderAbstractViewport.of(renderObject);
    final offset = viewport.getOffsetToReveal(renderObject, 0.0).offset;
    setState(() => _searchBarThreshold = offset);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final offset = _scrollController.offset;
    AppBarState newState = AppBarState.initial;

    if (offset >= _searchBarThreshold + 50.h && _searchBarThreshold > 0) {
      newState = AppBarState.search;
    } else if (offset > 50.h) {
      newState = AppBarState.named;
    }

    if (newState != _appBarState) {
      setState(() => _appBarState = newState);
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: const FloatingMenuButton(),
      body: SafeArea(
        top: false,
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            SliverAppBar(
              pinned: true,
              elevation: 0,
              backgroundColor: _appBarState == AppBarState.initial
                  ? AppColors.primary
                  : AppColors.background,
              leadingWidth: _appBarState == AppBarState.search ? 0 : null,
              leading: _appBarState == AppBarState.search
                  ? const SizedBox.shrink()
                  : Padding(
                      padding: EdgeInsets.only(
                        left: AppSpacing.screenH,
                        right: 5.w,
                      ),
                      child: GestureDetector(
                        onTap: () => context.pop(),
                        child: SvgPicture.asset(
                          'assets/icons/Back.svg',
                          colorFilter: ColorFilter.mode(
                            _appBarState == AppBarState.initial
                                ? AppColors.border
                                : AppColors.textHeading,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
              title: _appBarState == AppBarState.search
                  ? const SearchBarWidget(isBack: true, hintText: "Search")
                  : _appBarState == AppBarState.named
                  ? Text(
                      'Burger Bunker',
                      style: AppTextStyles.titleMedium.copyWith(
                        color: AppColors.textHeading,
                      ),
                    )
                  : null,
              actions: [
                if (_appBarState == AppBarState.initial) ...[
                  GestureDetector(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 8.h,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.border),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Row(
                        spacing: 4.w,
                        children: [
                          SvgPicture.asset('assets/icons/food/Group.svg'),
                          Text(
                            'Group Order',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.background,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      RestaurantOptionsBottomSheet.show(
                        context,
                        restaurantName: 'Burger Bunker',
                      );
                    },
                    icon: Icon(Icons.more_vert, color: AppColors.border),
                  ),
                ] else ...[
                  IconButton(
                    icon: SvgPicture.asset("assets/icons/food/AddContact.svg"),
                    style: IconButton.styleFrom(
                      fixedSize: Size(48.w, 48.w),
                      backgroundColor: AppColors.inputBackground,
                      side: BorderSide(color: AppColors.border),
                    ),
                    onPressed: () {},
                  ),
                  SizedBox(width: AppSpacing.screenH),
                ],
              ],
            ),
            MultiSliver(
              children: [
                const RestaurantHeader(),
                const GenieSubscriptionBanner(),
                const OffersCarousel(),

                Padding(
                  key: _searchBarKey,
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
                  child: const SearchBarWidget(
                    hintText: "Search for 'Sandwich'",
                  ),
                ),
              ],
            ),
            PinnedHeaderSliver(child: const DietaryFilters()),

            MultiSliver(
              children: [
                const TopPicksSection(),

                const RestaurantCategoryTabs(),

                const MenuGridSection(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
