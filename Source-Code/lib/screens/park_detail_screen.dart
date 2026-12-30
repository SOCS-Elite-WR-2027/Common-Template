import 'package:material_ui/material_ui.dart';

import '../models/dog_park.dart';
import '../widgets/amenity_chip.dart';

class ParkDetailScreen extends StatefulWidget {
  const ParkDetailScreen({
    super.key,
    required this.park,
    required this.isFavorite,
    required this.onToggleFavorite,
  });

  final DogPark park;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;

  @override
  State<ParkDetailScreen> createState() => _ParkDetailScreenState();
}

class _ParkDetailScreenState extends State<ParkDetailScreen> {
  late bool _isFavorite;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.isFavorite;
  }

  void _handleToggleFavorite() {
    widget.onToggleFavorite();
    setState(() => _isFavorite = !_isFavorite);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final park = widget.park;

    return Scaffold(
      appBar: AppBar(
        title: Text(park.name),
        actions: [
          IconButton(
            onPressed: _handleToggleFavorite,
            icon: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: _isFavorite ? Colors.red : null,
            ),
            tooltip: _isFavorite ? 'Remove favorite' : 'Save favorite',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 20),
              const SizedBox(width: 4),
              Text(
                '${park.rating} (${park.reviewCount} reviews)',
                style: theme.textTheme.titleSmall,
              ),
              const Spacer(),
              Text(
                park.isOpenNow ? 'Open now' : 'Closed',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: park.isOpenNow ? Colors.green.shade700 : theme.colorScheme.error,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.location_on_outlined),
            title: Text(park.address),
            subtitle: Text('${park.distanceKm.toStringAsFixed(1)} km away'),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.schedule),
            title: const Text('Opening Hours'),
            subtitle: Text(park.openingHours),
          ),
          const SizedBox(height: 16),
          Text(
            'About',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Text(park.description, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 20),
          Text(
            'Amenities',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: park.amenities.map((a) => AmenityChip(label: a)).toList(),
          ),
        ],
      ),
    );
  }
}
