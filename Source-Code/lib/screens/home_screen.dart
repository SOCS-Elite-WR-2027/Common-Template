import 'package:material_ui/material_ui.dart';

import '../models/dog_park.dart';
import '../services/park_service.dart';
import '../theme/app_theme.dart';
import '../widgets/amenity_chip.dart';
import '../widgets/park_card.dart';
import 'park_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.parkService,
    required this.onFavoritesChanged,
    this.onNavigateToSaved,
  });

  final ParkService parkService;
  final VoidCallback onFavoritesChanged;
  final VoidCallback? onNavigateToSaved;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _parksKey = GlobalKey();
  final GlobalKey _cafesKey = GlobalKey();
  final GlobalKey _trailsKey = GlobalKey();

  bool _fencedOnly = false;
  bool _smallDogOnly = false;
  bool _waterOnly = false;
  bool _openNowOnly = false;

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollTo(GlobalKey key) {
    final targetContext = key.currentContext;
    if (targetContext == null) return;
    Scrollable.ensureVisible(
      targetContext,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  void _openParkDetail(DogPark park) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ParkDetailScreen(
          park: park,
          isFavorite: widget.parkService.isFavorite(park.id),
          onToggleFavorite: () {
            widget.parkService.toggleFavorite(park.id);
            widget.onFavoritesChanged();
            setState(() {});
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final query = _searchController.text;
    final hasQuery = query.trim().isNotEmpty;
    final parks = widget.parkService.getParks(
      query: query,
      fencedOnly: _fencedOnly,
      smallDogOnly: _smallDogOnly,
      waterOnly: _waterOnly,
      openNowOnly: _openNowOnly,
    );
    final cafes = widget.parkService.getRecommendedCafes(query: query);
    final trails = widget.parkService.getPopularTrails(query: query);
    final totalResults = parks.length + cafes.length + trails.length;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 700;
            final maxContentWidth = isWide ? 860.0 : double.infinity;

            return Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxContentWidth),
                child: CustomScrollView(
                  controller: _scrollController,
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.md,
                          AppSpacing.md,
                          AppSpacing.md,
                          AppSpacing.sm,
                        ),
                        child: _BrandHeader(textTheme: theme.textTheme),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.sm,
                        ),
                        child: TextField(
                          controller: _searchController,
                          onChanged: (_) => setState(() {}),
                          decoration: InputDecoration(
                            hintText: 'Search dog parks, cafes, or trails',
                            prefixIcon: const Icon(Icons.search),
                            suffixIcon: _searchController.text.isEmpty
                                ? null
                                : IconButton(
                                    icon: const Icon(Icons.clear),
                                    onPressed: () {
                                      _searchController.clear();
                                      setState(() {});
                                    },
                                  ),
                          ),
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.sm,
                        ),
                        child: _QuickNavRow(
                          onParks: () => _scrollTo(_parksKey),
                          onCafes: () => _scrollTo(_cafesKey),
                          onTrails: () => _scrollTo(_trailsKey),
                          onSaved: widget.onNavigateToSaved,
                        ),
                      ),
                    ),
                    if (hasQuery)
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: AppSpacing.xs,
                          ),
                          child: Text(
                            '$totalResults result${totalResults == 1 ? '' : 's'} for "${query.trim()}"',
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppColors.forestGreen,
                            ),
                          ),
                        ),
                      ),
                    if (hasQuery && totalResults == 0)
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.xl),
                          child: Column(
                            children: [
                              const Icon(
                                Icons.search_off,
                                size: 48,
                                color: AppColors.mutedMoss,
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              Text(
                                'No places found',
                                style: theme.textTheme.titleMedium,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Try searching by park name, location, or category (park, cafe, trail).',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodySmall,
                              ),
                              const SizedBox(height: AppSpacing.md),
                              OutlinedButton(
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() {});
                                },
                                child: const Text('Clear search'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    SliverToBoxAdapter(
                      child: Padding(
                        key: _parksKey,
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.md,
                          AppSpacing.md,
                          AppSpacing.md,
                          AppSpacing.xs,
                        ),
                        child: _SectionHeader(
                          title: 'Nearby Dog Parks',
                          subtitle: '${parks.length} spots ready to explore',
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.xs,
                        ),
                        child: Row(
                          children: [
                            FilterChip(
                              label: const Text('Open Now'),
                              selected: _openNowOnly,
                              onSelected: (v) => setState(() => _openNowOnly = v),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            FilterChip(
                              label: const Text('Fenced'),
                              selected: _fencedOnly,
                              onSelected: (v) => setState(() => _fencedOnly = v),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            FilterChip(
                              label: const Text('Small Dogs'),
                              selected: _smallDogOnly,
                              onSelected: (v) => setState(() => _smallDogOnly = v),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            FilterChip(
                              label: const Text('Water'),
                              selected: _waterOnly,
                              onSelected: (v) => setState(() => _waterOnly = v),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (parks.isEmpty)
                      const SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.all(AppSpacing.lg),
                          child: Center(
                            child: Text('No dog parks match your filters.'),
                          ),
                        ),
                      )
                    else
                      SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final park = parks[index];
                            return ParkCard(
                              park: park,
                              isFavorite: widget.parkService.isFavorite(park.id),
                              onTap: () => _openParkDetail(park),
                              onToggleFavorite: () {
                                widget.parkService.toggleFavorite(park.id);
                                widget.onFavoritesChanged();
                                setState(() {});
                              },
                            );
                          },
                          childCount: parks.length,
                        ),
                      ),
                    SliverToBoxAdapter(
                      child: Padding(
                        key: _cafesKey,
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.md,
                          AppSpacing.lg,
                          AppSpacing.md,
                          AppSpacing.sm,
                        ),
                        child: const _SectionHeader(
                          title: 'Recommended Cafes',
                          subtitle: 'Dog-friendly patios & fresh water bowls',
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: SizedBox(
                        height: 132,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                          ),
                          itemCount: cafes.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(width: AppSpacing.sm),
                          itemBuilder: (context, index) {
                            return _CafeCard(cafe: cafes[index]);
                          },
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        key: _trailsKey,
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.md,
                          AppSpacing.lg,
                          AppSpacing.md,
                          AppSpacing.sm,
                        ),
                        child: const _SectionHeader(
                          title: 'Popular Trails',
                          subtitle: 'Scenic walks loved by local pups',
                        ),
                      ),
                    ),
                    SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) => _TrailTile(trail: trails[index]),
                        childCount: trails.length,
                      ),
                    ),
                    const SliverToBoxAdapter(
                      child: SizedBox(height: AppSpacing.lg),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _BrandHeader extends StatelessWidget {
  const _BrandHeader({required this.textTheme});

  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.forestGreen,
        borderRadius: BorderRadius.circular(AppRadii.md),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.pureWhite.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(AppRadii.sm),
            ),
            child: const Icon(
              Icons.pets,
              color: AppColors.pureWhite,
              size: 28,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'DogParksNear',
                  style: textTheme.titleLarge?.copyWith(
                    color: AppColors.pureWhite,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Find parks, cafes & trails for your pup',
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.sageMint,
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

class _QuickNavRow extends StatelessWidget {
  const _QuickNavRow({
    required this.onParks,
    required this.onCafes,
    required this.onTrails,
    this.onSaved,
  });

  final VoidCallback onParks;
  final VoidCallback onCafes;
  final VoidCallback onTrails;
  final VoidCallback? onSaved;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _QuickNavItem(
            icon: Icons.park_outlined,
            label: 'Parks',
            onTap: onParks,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: _QuickNavItem(
            icon: Icons.local_cafe_outlined,
            label: 'Cafes',
            onTap: onCafes,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: _QuickNavItem(
            icon: Icons.terrain_outlined,
            label: 'Trails',
            onTap: onTrails,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: _QuickNavItem(
            icon: Icons.favorite_border,
            label: 'Saved',
            onTap: onSaved ?? () {},
          ),
        ),
      ],
    );
  }
}

class _QuickNavItem extends StatelessWidget {
  const _QuickNavItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.pureWhite,
      borderRadius: BorderRadius.circular(AppRadii.md),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.md),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.md),
            border: Border.all(color: AppColors.softStone),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: AppColors.forestGreen, size: 22),
              const SizedBox(height: 4),
              Text(
                label,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: textTheme.titleMedium),
        const SizedBox(height: 2),
        Text(subtitle, style: textTheme.bodySmall),
      ],
    );
  }
}

class _CafeCard extends StatelessWidget {
  const _CafeCard({required this.cafe});

  final DogCafe cafe;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      width: 220,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.pureWhite,
        borderRadius: BorderRadius.circular(AppRadii.md),
        border: Border.all(color: AppColors.softStone),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(
                Icons.local_cafe,
                color: AppColors.forestGreen,
                size: 18,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  cafe.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleSmall,
                ),
              ),
            ],
          ),
          Row(
            children: [
              const Icon(Icons.star, size: 15, color: AppColors.warmAmber),
              const SizedBox(width: 4),
              Text('${cafe.rating}', style: textTheme.bodySmall),
              const SizedBox(width: 10),
              Text(
                '${cafe.distanceKm.toStringAsFixed(1)} km',
                style: textTheme.bodySmall,
              ),
            ],
          ),
          AmenityChip(label: cafe.tag),
        ],
      ),
    );
  }
}

class _TrailTile extends StatelessWidget {
  const _TrailTile({required this.trail});

  final DogTrail trail;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: ListTile(
        leading: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: AppColors.sageMint,
            borderRadius: BorderRadius.circular(AppRadii.sm),
          ),
          child: const Icon(
            Icons.terrain,
            color: AppColors.forestGreen,
          ),
        ),
        title: Text(trail.name, style: textTheme.titleSmall),
        subtitle: Text(
          '${trail.lengthKm.toStringAsFixed(1)} km • ${trail.difficulty} • ${trail.isOffLeash ? 'Off-leash' : 'Leashed'}',
          style: textTheme.bodySmall,
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.star, size: 16, color: AppColors.warmAmber),
            const SizedBox(width: 2),
            Text('${trail.rating}', style: textTheme.labelMedium),
          ],
        ),
      ),
    );
  }
}
