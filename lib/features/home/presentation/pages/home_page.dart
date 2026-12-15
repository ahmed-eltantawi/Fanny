import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/utils/adaptive_layout.dart';
import '../../../../features/auth/domain/entities/user_entity.dart';
import '../../../../features/auth/presentation/bloc/auth_cubit.dart';
import '../../../../features/auth/presentation/bloc/auth_state.dart';
import '../../../../features/home/domain/entities/service_category_entity.dart';
import '../../../../features/requests/domain/entities/request_entity.dart';
import '../../../../shared/data/firestore_app_data_service.dart';
import '../../../../shared/data/mock_data.dart';
import '../../../../shared/widgets/network_avatar.dart';
import '../../../../shared/widgets/shimmer_loading.dart';
import '../../../../shared/widgets/status_badge.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _loading = true;
  final TextEditingController _searchCtrl = TextEditingController();
  String _searchQuery = '';
  String? _selectedCategoryId;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) setState(() => _loading = false);
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final authState = context.watch<AuthCubit>().state;
    final user = authState is AuthAuthenticated ? authState.user : null;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          _buildAppBar(context, l, user),
          SliverToBoxAdapter(
            child: AdaptiveBody(
              child: _loading
                  ? const _HomeShimmer()
                  : _HomeContent(
                      user: user,
                      l: l,
                      searchQuery: _searchQuery,
                      selectedCategoryId: _selectedCategoryId,
                      onCategoryTap: (catId) {
                        setState(() {
                          _selectedCategoryId =
                              _selectedCategoryId == catId ? null : catId;
                        });
                      },
                    ),
            ),
          ),
        ],
      ),
      floatingActionButton: FadeInUp(
        duration: const Duration(milliseconds: 500),
        child: FloatingActionButton.extended(
          onPressed: () => context.push('/create-request'),
          icon: const Icon(Icons.add_rounded),
          label: Text(l.createRequest,
              style: const TextStyle(
                  fontWeight: FontWeight.w700, fontFamily: 'Cairo')),
          backgroundColor: AppColors.accent,
          foregroundColor: AppColors.textPrimary,
          elevation: 4,
        ),
      ),
    );
  }

  Widget _buildAppBar(
      BuildContext context, AppLocalizations l, UserEntity? user) {
    return SliverAppBar(
      expandedHeight: 190,
      floating: false,
      pinned: true,
      elevation: 0,
      backgroundColor: AppColors.primary,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primaryDark,
                AppColors.primary,
                AppColors.primaryLight
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.lg, vertical: AppSizes.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  FadeInDown(
                    duration: const Duration(milliseconds: 500),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${l.hello}${user?.name ?? ''}  👋',
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                  fontFamily: 'Cairo',
                                ),
                              ),
                              Text(
                                l.whatDoYouNeed,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: 'Cairo',
                                ),
                              ),
                            ],
                          ),
                        ),
                        Hero(
                          tag: 'home_user_avatar',
                          child: NetworkAvatar(
                            radius: 24,
                            imageUrl: user?.avatarUrl,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSizes.sm),
                  FadeInUp(
                    duration: const Duration(milliseconds: 500),
                    delay: const Duration(milliseconds: 120),
                    child: Container(
                      height: 46,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
                        border: Border.all(
                            color: Colors.white.withValues(alpha: 0.35)),
                      ),
                      child: TextField(
                        controller: _searchCtrl,
                        onChanged: (v) => setState(() => _searchQuery = v.trim()),
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontFamily: 'Cairo'),
                        cursorColor: Colors.white,
                        decoration: InputDecoration(
                          filled: false,
                          hintText: l.searchHint,
                          hintStyle: const TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                              fontFamily: 'Cairo'),
                          prefixIcon: const Icon(Icons.search_rounded,
                              color: Colors.white70, size: 20),
                          suffixIcon: _searchQuery.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.close_rounded,
                                      color: Colors.white70, size: 18),
                                  onPressed: () {
                                    _searchCtrl.clear();
                                    setState(() => _searchQuery = '');
                                  },
                                )
                              : null,
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSizes.sm),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  final UserEntity? user;
  final AppLocalizations l;
  final String searchQuery;
  final String? selectedCategoryId;
  final ValueChanged<String> onCategoryTap;

  const _HomeContent({
    this.user,
    required this.l,
    required this.searchQuery,
    required this.selectedCategoryId,
    required this.onCategoryTap,
  });

  @override
  Widget build(BuildContext context) {
    final isAr = Directionality.of(context) == TextDirection.rtl;

    return FutureBuilder<(List<RequestEntity>, List<UserEntity>)>(
      future: _loadData(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const _HomeShimmer();
        }
        final allRequests = snapshot.data?.$1 ?? const <RequestEntity>[];
        final allTechs = snapshot.data?.$2 ?? const <UserEntity>[];

        final q = searchQuery.toLowerCase();
        final requests = allRequests.where((r) {
          final matchesCat =
              selectedCategoryId == null || r.category == selectedCategoryId;
          final matchesQuery = q.isEmpty ||
              r.title.toLowerCase().contains(q) ||
              r.location.toLowerCase().contains(q) ||
              r.categoryNameAr.toLowerCase().contains(q) ||
              r.categoryNameEn.toLowerCase().contains(q);
          return matchesCat && matchesQuery;
        }).toList();

        final technicians = allTechs.where((t) {
          final matchesCat = selectedCategoryId == null ||
              t.specialty == selectedCategoryId;
          final matchesQuery = q.isEmpty ||
              t.name.toLowerCase().contains(q) ||
              (t.specialty ?? '').toLowerCase().contains(q);
          return matchesCat && matchesQuery;
        }).toList();

        return LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth >= 1024;
            if (!isDesktop) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppSizes.md),
                  FadeInDown(
                    duration: const Duration(milliseconds: 500),
                    child: const _PromoBannerCarousel(),
                  ),
                  const SizedBox(height: AppSizes.md),
                  FadeInDown(
                    duration: const Duration(milliseconds: 550),
                    child: Padding(
                      padding:
                          const EdgeInsets.symmetric(horizontal: AppSizes.md),
                      child: _WalletSummaryCard(l: l),
                    ),
                  ),
                  const SizedBox(height: AppSizes.md),
                  _SectionHeader(
                    title: l.categories,
                    actionLabel: selectedCategoryId != null
                        ? (isAr ? 'إظهار الكل' : 'Reset')
                        : l.seeAll,
                    onTap: selectedCategoryId != null
                        ? () => onCategoryTap(selectedCategoryId!)
                        : () => _showAllCategoriesSheet(context, isAr),
                  ),
                  const SizedBox(height: AppSizes.sm),
                  _CategoryGrid(
                    categories: MockData.categories,
                    selectedId: selectedCategoryId,
                    onTap: onCategoryTap,
                  ),
                  const SizedBox(height: AppSizes.md),
                  FadeInUp(
                    duration: const Duration(milliseconds: 550),
                    delay: const Duration(milliseconds: 80),
                    child: Padding(
                      padding:
                          const EdgeInsets.symmetric(horizontal: AppSizes.md),
                      child: _TopTechniciansCard(
                        technicians: technicians.isEmpty && q.isEmpty
                            ? allTechs
                            : technicians,
                        l: l,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSizes.md),
                  _SectionHeader(
                    title: l.recentRequests,
                    actionLabel: l.seeAll,
                    onTap: () => context.push('/create-request'),
                  ),
                  const SizedBox(height: AppSizes.sm),
                  if (requests.isEmpty)
                    _EmptyRequests(l: l)
                  else
                    ...List.generate(
                      requests.length,
                      (i) => FadeInUp(
                        delay: Duration(milliseconds: 70 * i),
                        duration: const Duration(milliseconds: 450),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: AppSizes.md, vertical: AppSizes.xs),
                          child: _HomeRequestCard(request: requests[i]),
                        ),
                      ),
                    ),
                  const SizedBox(height: 100),
                ],
              );
            }

            return Padding(
              padding: const EdgeInsets.all(AppSizes.md),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 4,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FadeInDown(
                          duration: const Duration(milliseconds: 500),
                          child: const _PromoBannerCarousel(horizontalPadding: 0),
                        ),
                        const SizedBox(height: AppSizes.md),
                        FadeInDown(
                          duration: const Duration(milliseconds: 550),
                          child: _WalletSummaryCard(l: l),
                        ),
                        const SizedBox(height: AppSizes.md),
                        _SectionHeader(
                          title: l.categories,
                          actionLabel: selectedCategoryId != null
                              ? (isAr ? 'إظهار الكل' : 'Reset')
                              : l.seeAll,
                          onTap: selectedCategoryId != null
                              ? () => onCategoryTap(selectedCategoryId!)
                              : () => _showAllCategoriesSheet(context, isAr),
                        ),
                        const SizedBox(height: AppSizes.sm),
                        _CategoryGrid(
                          categories: MockData.categories,
                          selectedId: selectedCategoryId,
                          onTap: onCategoryTap,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSizes.md),
                  Expanded(
                    flex: 6,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FadeInUp(
                          duration: const Duration(milliseconds: 550),
                          delay: const Duration(milliseconds: 80),
                          child: _TopTechniciansCard(
                            technicians: technicians.isEmpty && q.isEmpty
                                ? allTechs
                                : technicians,
                            l: l,
                          ),
                        ),
                        const SizedBox(height: AppSizes.md),
                        _SectionHeader(
                          title: l.recentRequests,
                          actionLabel: l.seeAll,
                          onTap: () => context.push('/create-request'),
                        ),
                        const SizedBox(height: AppSizes.sm),
                        if (requests.isEmpty)
                          _EmptyRequests(l: l)
                        else
                          ...List.generate(
                            requests.length,
                            (i) => FadeInUp(
                              delay: Duration(milliseconds: 70 * i),
                              duration: const Duration(milliseconds: 450),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: AppSizes.xs),
                                child: _HomeRequestCard(request: requests[i]),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future<(List<RequestEntity>, List<UserEntity>)> _loadData() async {
    final service = sl<FirestoreAppDataService>();
    final recent = user == null
        ? MockData.getAllRequests().take(5).toList()
        : await service.getCustomerRecentRequests(user!.id);
    final topTechs = await service.getTopTechnicians();
    return (recent, topTechs);
  }

  void _showAllCategoriesSheet(BuildContext context, bool isAr) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.divider,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              isAr ? 'جميع التخصصات المتاحة' : 'All Service Categories',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 14,
              children: MockData.categories
                  .map((cat) => _CategoryChip(
                        category: cat,
                        color: Color(cat.colorValue),
                        isSelected: selectedCategoryId == cat.id,
                        onTap: () {
                          Navigator.pop(ctx);
                          onCategoryTap(cat.id);
                        },
                      ))
                  .toList(),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// Promo Banner Carousel
// ══════════════════════════════════════════════════════════════════════════════
class _PromoBannerCarousel extends StatefulWidget {
  final double horizontalPadding;
  const _PromoBannerCarousel({this.horizontalPadding = AppSizes.md});

  @override
  State<_PromoBannerCarousel> createState() => _PromoBannerCarouselState();
}

class _PromoBannerCarouselState extends State<_PromoBannerCarousel> {
  final PageController _pageCtrl = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isAr = Directionality.of(context) == TextDirection.rtl;
    final banners = MockData.promoBanners;

    return Column(
      children: [
        SizedBox(
          height: 142,
          child: PageView.builder(
            controller: _pageCtrl,
            itemCount: banners.length,
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemBuilder: (context, i) {
              final b = banners[i];
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: widget.horizontalPadding),
                child: GestureDetector(
                  onTap: () => context.push('/create-request'),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(b.startColor), Color(b.endColor)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Color(b.endColor).withValues(alpha: 0.25),
                          blurRadius: 14,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(18),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 3),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.22),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  isAr ? b.badgeAr : b.badgeEn,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    fontFamily: 'Cairo',
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                isAr ? b.titleAr : b.titleEn,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  fontFamily: 'Cairo',
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                isAr ? b.subtitleAr : b.subtitleEn,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.85),
                                  fontSize: 12,
                                  fontFamily: 'Cairo',
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.arrow_forward_rounded,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            banners.length,
            (i) => AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: _currentPage == i ? 20 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: _currentPage == i
                    ? AppColors.primary
                    : AppColors.primary.withValues(alpha: 0.25),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String actionLabel;
  final VoidCallback? onTap;
  const _SectionHeader(
      {required this.title, required this.actionLabel, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.md),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700)),
          TextButton(onPressed: onTap, child: Text(actionLabel)),
        ],
      ),
    );
  }
}

class _CategoryGrid extends StatelessWidget {
  final List<ServiceCategoryEntity> categories;
  final String? selectedId;
  final ValueChanged<String> onTap;

  const _CategoryGrid({
    required this.categories,
    required this.selectedId,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop = AdaptiveLayout.isDesktop(context);
    if (!isDesktop) {
      return SizedBox(
        height: 112,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.md),
          itemCount: categories.length,
          itemBuilder: (context, i) {
            final cat = categories[i];
            final color = Color(cat.colorValue);
            return FadeInLeft(
              delay: Duration(milliseconds: 45 * i),
              duration: const Duration(milliseconds: 380),
              child: Padding(
                padding: const EdgeInsets.only(right: AppSizes.sm),
                child: _CategoryChip(
                  category: cat,
                  color: color,
                  isSelected: selectedId == cat.id,
                  onTap: () => onTap(cat.id),
                ),
              ),
            );
          },
        ),
      );
    }

    return Wrap(
      spacing: AppSizes.sm,
      runSpacing: AppSizes.sm,
      children: [
        ...categories.asMap().entries.map((entry) {
          final i = entry.key;
          final cat = entry.value;
          final color = Color(cat.colorValue);
          return FadeInLeft(
            delay: Duration(milliseconds: 45 * i),
            duration: const Duration(milliseconds: 380),
            child: _CategoryChip(
              category: cat,
              color: color,
              isSelected: selectedId == cat.id,
              onTap: () => onTap(cat.id),
            ),
          );
        }),
      ],
    );
  }
}

class _CategoryChip extends StatefulWidget {
  final ServiceCategoryEntity category;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.category,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_CategoryChip> createState() => _CategoryChipState();
}

class _CategoryChipState extends State<_CategoryChip> {
  bool _pressed = false;

  static const _iconMap = <String, IconData>{
    'plumbing': Icons.plumbing_rounded,
    'electrical_services': Icons.electrical_services_rounded,
    'carpenter': Icons.carpenter_rounded,
    'format_paint': Icons.format_paint_rounded,
    'ac_unit': Icons.ac_unit_rounded,
    'cleaning_services': Icons.cleaning_services_rounded,
    'kitchen': Icons.kitchen_rounded,
    'build': Icons.build_rounded,
    'window': Icons.window_rounded,
    'home_repair_service': Icons.home_repair_service_rounded,
  };

  @override
  Widget build(BuildContext context) {
    final isAr = Directionality.of(context) == TextDirection.rtl;
    final name = isAr ? widget.category.nameAr : widget.category.nameEn;
    final icon = _iconMap[widget.category.iconName] ?? Icons.build_rounded;

    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.93 : 1.0,
        duration: const Duration(milliseconds: 150),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: widget.isSelected
                    ? widget.color
                    : widget.color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AppSizes.radiusMD),
                border: Border.all(
                  color: widget.isSelected
                      ? widget.color
                      : widget.color.withValues(alpha: 0.25),
                  width: widget.isSelected ? 2 : 1,
                ),
              ),
              child: Icon(
                icon,
                color: widget.isSelected ? Colors.white : widget.color,
                size: 28,
              ),
            ),
            const SizedBox(height: 6),
            SizedBox(
              width: 68,
              child: Text(
                name,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight:
                      widget.isSelected ? FontWeight.w800 : FontWeight.w600,
                  color: widget.isSelected ? widget.color : AppColors.textPrimary,
                  fontFamily: 'Cairo',
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeRequestCard extends StatelessWidget {
  final RequestEntity request;
  const _HomeRequestCard({required this.request});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final isAr = Directionality.of(context) == TextDirection.rtl;
    final catColor = Color(MockData.categories
        .firstWhere((c) => c.id == request.category,
            orElse: () => MockData.categories.first)
        .colorValue);

    return InkWell(
      onTap: () => context.push('/offers', extra: request),
      borderRadius: BorderRadius.circular(AppSizes.radiusLG),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSizes.radiusLG),
          border: Border.all(color: AppColors.cardBorder),
          boxShadow: [
            BoxShadow(
                color: AppColors.shadow,
                blurRadius: 10,
                offset: const Offset(0, 3))
          ],
        ),
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: catColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(AppSizes.radiusSM),
                  ),
                  child: Icon(Icons.build_circle_outlined,
                      color: catColor, size: 22),
                ),
                const SizedBox(width: AppSizes.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(request.title,
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(fontWeight: FontWeight.w700),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                      Row(
                        children: [
                          Text(
                            isAr
                                ? request.categoryNameAr
                                : request.categoryNameEn,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          const SizedBox(width: 8),
                          const Icon(Icons.location_on_outlined,
                              size: 13, color: AppColors.textHint),
                          const SizedBox(width: 2),
                          Expanded(
                            child: Text(
                              request.location,
                              style: Theme.of(context).textTheme.bodySmall,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                StatusBadge(status: request.status, small: true),
              ],
            ),
            const SizedBox(height: AppSizes.sm),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (request.budget != null)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.primarySurface,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${request.budget!.toInt()} ${l.egp}',
                      style: const TextStyle(
                        color: AppColors.primaryDark,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ),
                Row(
                  children: [
                    if (request.offersCount > 0)
                      Text(
                        '${request.offersCount} ${l.offersCount}',
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    const SizedBox(width: 4),
                    const Icon(Icons.arrow_forward_ios_rounded,
                        size: 12, color: AppColors.textHint),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyRequests extends StatelessWidget {
  final AppLocalizations l;
  const _EmptyRequests({required this.l});

  @override
  Widget build(BuildContext context) {
    return FadeIn(
      duration: const Duration(milliseconds: 500),
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.lg, vertical: AppSizes.xl),
        child: Center(
          child: Column(
            children: [
              const Icon(Icons.inbox_rounded,
                  size: 64, color: AppColors.divider),
              const SizedBox(height: AppSizes.md),
              Text(l.noRequestsYet,
                  style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: AppSizes.xs),
              Text(l.createFirstRequest,
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}

class _HomeShimmer extends StatelessWidget {
  const _HomeShimmer();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: AppSizes.md),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSizes.md),
          child: ShimmerCategoryGrid(),
        ),
        const SizedBox(height: AppSizes.md),
        SizedBox(height: 300, child: ShimmerRequestList(count: 3)),
      ],
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// Wallet Summary Card
// ══════════════════════════════════════════════════════════════════════════════
class _WalletSummaryCard extends StatelessWidget {
  final AppLocalizations l;
  const _WalletSummaryCard({required this.l});

  @override
  Widget build(BuildContext context) {
    final isAr = Directionality.of(context) == TextDirection.rtl;
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withValues(alpha: 0.35),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.account_balance_wallet_outlined,
                  color: Colors.white54, size: 18),
              const SizedBox(width: 6),
              Text(
                isAr ? 'رصيد محفظة فاني' : 'Fanny Wallet Balance',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  isAr ? '+150 ج.م كاش باك' : '+150 EGP Cashback',
                  style: const TextStyle(
                    color: AppColors.primaryLight,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                '4,850',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  fontFamily: 'Cairo',
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(width: 6),
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  l.egp,
                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 15,
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: Material(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => _showWalletSheet(context, isAr),
                    child: SizedBox(
                      height: 44,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.add_card_rounded,
                              color: Colors.white, size: 18),
                          const SizedBox(width: 6),
                          Text(
                            isAr ? 'شحن / سحب' : 'Top-up / Withdraw',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              fontFamily: 'Cairo',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Material(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => _showWalletSheet(context, isAr),
                    child: Container(
                      height: 44,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: Colors.white.withValues(alpha: 0.15)),
                      ),
                      child: Center(
                        child: Text(
                          isAr ? 'سجل المعاملات' : 'Transactions',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Cairo',
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showWalletSheet(BuildContext context, bool isAr) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.divider,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              isAr ? 'سجل معاملات المحفظة' : 'Wallet Transactions',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            ...MockData.walletTransactions.map(
              (tx) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(
                  backgroundColor: tx.isCredit
                      ? AppColors.successSurface
                      : AppColors.errorSurface,
                  child: Icon(
                    tx.isCredit
                        ? Icons.arrow_downward_rounded
                        : Icons.arrow_upward_rounded,
                    color: tx.isCredit ? AppColors.success : AppColors.error,
                    size: 18,
                  ),
                ),
                title: Text(
                  isAr ? tx.titleAr : tx.titleEn,
                  style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.w600,
                      fontSize: 13),
                ),
                trailing: Text(
                  '${tx.isCredit ? '+' : '-'}${tx.amount.toInt()} ${l.egp}',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.w800,
                    color: tx.isCredit ? AppColors.success : AppColors.error,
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

// ══════════════════════════════════════════════════════════════════════════════
// Top Technicians Card
// ══════════════════════════════════════════════════════════════════════════════
class _TopTechniciansCard extends StatelessWidget {
  final List<UserEntity> technicians;
  final AppLocalizations l;
  const _TopTechniciansCard({required this.technicians, required this.l});

  @override
  Widget build(BuildContext context) {
    final isAr = Directionality.of(context) == TextDirection.rtl;
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0F172A), Color(0xFF1A2540)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withValues(alpha: 0.35),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                isAr ? 'أشطر الصنايعية المعتمدين' : 'Top Verified Technicians',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Cairo',
                ),
              ),
              const Icon(Icons.emoji_events_outlined,
                  color: Color(0xFFFFA000), size: 22),
            ],
          ),
          const SizedBox(height: 14),
          if (technicians.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Center(
                child: Text(
                  isAr ? 'لا يوجد فنيون مطابقون' : 'No matching technicians',
                  style: const TextStyle(color: Colors.white54, fontFamily: 'Cairo'),
                ),
              ),
            )
          else
            ...List.generate(technicians.length, (i) {
              final tech = technicians[i];
              return FadeInRight(
                delay: Duration(milliseconds: 60 * i),
                duration: const Duration(milliseconds: 400),
                child: _TechnicianRow(
                  tech: tech,
                  rank: i + 1,
                  onTap: () => _showTechnicianDetails(context, tech, isAr),
                ),
              );
            }),
          const SizedBox(height: 10),
          Material(
            color: const Color(0xFFE8F8EF).withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => _showAllTechniciansSheet(context, isAr),
              child: Container(
                width: double.infinity,
                height: 44,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.35)),
                ),
                child: Center(
                  child: Text(
                    isAr
                        ? 'عرض كل الفنيين (${MockData.getAllTechnicians().length})'
                        : 'View All Technicians (${MockData.getAllTechnicians().length})',
                    style: const TextStyle(
                      color: Color(0xFFB2F5D8),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showTechnicianDetails(
      BuildContext context, UserEntity tech, bool isAr) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                NetworkAvatar(radius: 32, imageUrl: tech.avatarUrl),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tech.name,
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.star_rounded,
                              color: AppColors.accent, size: 18),
                          const SizedBox(width: 4),
                          Text(
                            '${tech.rating?.toStringAsFixed(1) ?? '4.8'} • ${tech.completedJobs ?? 0} ${isAr ? 'مهمة مكتملة' : 'jobs'}',
                            style: const TextStyle(
                                fontFamily: 'Cairo',
                                fontWeight: FontWeight.w600,
                                color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (tech.bio != null && tech.bio!.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(
                tech.bio!,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textPrimary,
                      height: 1.5,
                    ),
              ),
            ],
            const SizedBox(height: 18),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(ctx);
                context.push('/create-request');
              },
              icon: const Icon(Icons.add_task_rounded),
              label: Text(isAr ? 'اطلب خدمة الآن' : 'Request Service Now'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAllTechniciansSheet(BuildContext context, bool isAr) {
    final allTechs = MockData.getAllTechnicians();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.72,
        maxChildSize: 0.92,
        builder: (_, scrollCtrl) => Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.divider,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                isAr ? 'كل الفنيين المعتمدين' : 'All Verified Technicians',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.separated(
                  controller: scrollCtrl,
                  itemCount: allTechs.length,
                  separatorBuilder: (_, __) => const Divider(height: 16),
                  itemBuilder: (_, i) {
                    final tech = allTechs[i];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading:
                          NetworkAvatar(radius: 26, imageUrl: tech.avatarUrl),
                      title: Text(tech.name,
                          style: const TextStyle(
                              fontFamily: 'Cairo',
                              fontWeight: FontWeight.w700)),
                      subtitle: Text(
                        tech.bio ?? '',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontFamily: 'Cairo', fontSize: 12),
                      ),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.star_rounded,
                                  color: AppColors.accent, size: 16),
                              const SizedBox(width: 2),
                              Text(
                                tech.rating?.toStringAsFixed(1) ?? '4.8',
                                style: const TextStyle(
                                    fontFamily: 'Cairo',
                                    fontWeight: FontWeight.w700),
                              ),
                            ],
                          ),
                          Text(
                            '${tech.completedJobs ?? 0} ${isAr ? 'عمل' : 'jobs'}',
                            style: const TextStyle(
                                fontSize: 11,
                                color: AppColors.textHint,
                                fontFamily: 'Cairo'),
                          ),
                        ],
                      ),
                      onTap: () {
                        Navigator.pop(ctx);
                        _showTechnicianDetails(context, tech, isAr);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TechnicianRow extends StatelessWidget {
  final UserEntity tech;
  final int rank;
  final VoidCallback onTap;

  const _TechnicianRow({
    required this.tech,
    required this.rank,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isAr = Directionality.of(context) == TextDirection.rtl;
    final specialty = tech.specialty ?? '';
    final specLabel = _specialtyLabel(specialty, isAr);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(
          children: [
            NetworkAvatar(
              radius: 25,
              imageUrl: tech.avatarUrl,
              backgroundColor: AppColors.primaryDark.withValues(alpha: 0.3),
              iconColor: Colors.white54,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tech.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        specLabel,
                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: 12,
                          fontFamily: 'Cairo',
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Icon(Icons.star_rounded,
                          color: Color(0xFFFFA000), size: 13),
                      const SizedBox(width: 2),
                      Text(
                        tech.rating?.toStringAsFixed(1) ?? '-',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '(${tech.completedJobs ?? 0})',
                        style: const TextStyle(
                          color: Colors.white38,
                          fontSize: 11,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: rank == 1
                    ? AppColors.accent.withValues(alpha: 0.25)
                    : Colors.white.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  '$rank',
                  style: TextStyle(
                    color: rank == 1 ? AppColors.accentLight : Colors.white70,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _specialtyLabel(String specialty, bool isAr) {
    const map = {
      'plumbing': ('سباكة', 'Plumbing'),
      'electrical': ('كهرباء', 'Electrical'),
      'carpentry': ('نجارة', 'Carpentry'),
      'painting': ('دهانات', 'Painting'),
      'ac_repair': ('تكييف', 'AC Repair'),
      'cleaning': ('تنظيف', 'Cleaning'),
      'appliances': ('صيانة أجهزة', 'Appliances'),
      'aluminum': ('ألوميتال', 'Aluminum'),
      'masonry': ('محارة وسيراميك', 'Masonry'),
      'general_repair': ('إصلاح عام', 'General Repair'),
    };
    final entry = map[specialty];
    if (entry == null) return specialty;
    return isAr ? entry.$1 : entry.$2;
  }
}
