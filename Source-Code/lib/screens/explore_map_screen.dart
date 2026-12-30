import 'package:material_ui/material_ui.dart';

import '../models/dog_park.dart';
import '../services/park_service.dart';
import '../theme/app_theme.dart';
import 'park_detail_screen.dart';

class ExploreMapScreen extends StatelessWidget {
  const ExploreMapScreen({
    super.key,
    required this.parkService,
    required this.onFavoritesChanged,
  });

  final ParkService parkService;
  final VoidCallback onFavoritesChanged;

  void _openParkDetail(BuildContext context, DogPark park) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ParkDetailScreen(
          park: park,
          isFavorite: parkService.isFavorite(park.id),
          onToggleFavorite: () {
            parkService.toggleFavorite(park.id);
            onFavoritesChanged();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final parks = parkService.getParks();

    return Scaffold(
      appBar: AppBar(title: const Text('Explore Map')),
      body: Column(
        children: [
          Container(
            height: 220,
            margin: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.sageMint,
              borderRadius: BorderRadius.circular(AppRadii.md),
              border: Border.all(color: AppColors.softStone),
            ),
            child: Stack(
              children: [
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.map_outlined,
                        size: 48,
                        color: AppColors.forestGreen,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        'Nearby Dog Parks Map',
                        style: textTheme.titleMedium?.copyWith(
                          color: AppColors.forestGreen,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${parks.length} pins in your area',
                        style: textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                const Positioned(
                  top: 32,
                  left: 48,
                  child: Icon(Icons.location_on, color: AppColors.forestGreen, size: 32),
                ),
                const Positioned(
                  bottom: 44,
                  right: 60,
                  child: Icon(Icons.location_on, color: AppColors.leafGreen, size: 30),
                ),
                const Positioned(
                  top: 64,
                  right: 90,
                  child: Icon(Icons.location_on, color: AppColors.forestGreen, size: 28),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: parks.length,
              itemBuilder: (context, index) {
                final park = parks[index];
                return Card(
                  child: ListTile(
                    leading: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.sageMint,
                        borderRadius: BorderRadius.circular(AppRadii.sm),
                      ),
                      child: const Icon(
                        Icons.park,
                        color: AppColors.forestGreen,
                      ),
                    ),
                    title: Text(park.name, style: textTheme.titleSmall),
                    subtitle: Text(
                      '${park.address} • ${park.distanceKm.toStringAsFixed(1)} km',
                      style: textTheme.bodySmall,
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _openParkDetail(context, park),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
