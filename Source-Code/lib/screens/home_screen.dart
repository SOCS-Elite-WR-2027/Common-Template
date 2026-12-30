import 'package:material_ui/material_ui.dart';

import '../models/dog_park.dart';
import '../services/park_service.dart';
import '../widgets/park_card.dart';
import 'park_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.parkService,
    required this.onFavoritesChanged,
  });

  final ParkService parkService;
  final VoidCallback onFavoritesChanged;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _fencedOnly = false;
  bool _smallDogOnly = false;
  bool _waterOnly = false;
  bool _openNowOnly = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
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
    final parks = widget.parkService.getParks(
      query: _searchController.text,
      fencedOnly: _fencedOnly,
      smallDogOnly: _smallDogOnly,
      waterOnly: _waterOnly,
      openNowOnly: _openNowOnly,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('DogParksNear'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search dog parks or amenities',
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
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              children: [
                FilterChip(
                  label: const Text('Open Now'),
                  selected: _openNowOnly,
                  onSelected: (v) => setState(() => _openNowOnly = v),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Fenced'),
                  selected: _fencedOnly,
                  onSelected: (v) => setState(() => _fencedOnly = v),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Small Dogs'),
                  selected: _smallDogOnly,
                  onSelected: (v) => setState(() => _smallDogOnly = v),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Water'),
                  selected: _waterOnly,
                  onSelected: (v) => setState(() => _waterOnly = v),
                ),
              ],
            ),
          ),
          Expanded(
            child: parks.isEmpty
                ? const Center(
                    child: Text('No dog parks match your filters.'),
                  )
                : ListView.builder(
                    itemCount: parks.length,
                    itemBuilder: (context, index) {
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
                  ),
          ),
        ],
      ),
    );
  }
}
