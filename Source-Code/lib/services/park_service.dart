import '../models/dog_park.dart';

class DogCafe {
  const DogCafe({
    required this.name,
    required this.distanceKm,
    required this.rating,
    required this.tag,
    this.fencingStatus = FencingStatus.unknown,
  });

  final String name;
  final double distanceKm;
  final double rating;
  final String tag;
  final FencingStatus fencingStatus;
}

class DogTrail {
  const DogTrail({
    required this.name,
    required this.lengthKm,
    required this.difficulty,
    required this.rating,
    required this.isOffLeash,
    this.fencingStatus = FencingStatus.unknown,
  });

  final String name;
  final double lengthKm;
  final String difficulty;
  final double rating;
  final bool isOffLeash;
  final FencingStatus fencingStatus;
}

class ParkService {
  static const List<DogPark> _sampleParks = [
    DogPark(
      id: 'park-1',
      name: 'Green Valley Dog Park',
      address: '142 Oakridge Ave',
      latitude: 12.9716,
      longitude: 77.5946,
      distanceKm: 0.8,
      rating: 4.8,
      reviewCount: 214,
      isOpenNow: true,
      isFenced: true,
      fencingStatus: FencingStatus.fenced,
      hasSmallDogArea: true,
      hasWaterStation: true,
      openingHours: '6:00 AM - 9:00 PM',
      description:
          'Spacious shaded lawn with double-gated entries, separate small and large dog enclosures, and fresh water bowls.',
      amenities: ['Fenced', 'Small Dog Area', 'Water Station', 'Shaded'],
    ),
    DogPark(
      id: 'park-2',
      name: 'Lakeside Paw Commons',
      address: '88 Harbor Loop Rd',
      latitude: 12.9784,
      longitude: 77.6408,
      distanceKm: 2.1,
      rating: 4.6,
      reviewCount: 158,
      isOpenNow: true,
      isFenced: true,
      fencingStatus: FencingStatus.partiallyFenced,
      hasSmallDogArea: false,
      hasWaterStation: true,
      openingHours: '5:30 AM - 8:30 PM',
      description:
          'Open grassy trail alongside the lake with agile ramps, waste bag dispensers, and evening lighting.',
      amenities: ['Fenced', 'Water Station', 'Lighting', 'Parking'],
    ),
    DogPark(
      id: 'park-3',
      name: 'Maple Grove Run',
      address: '27 Maple Street',
      latitude: 12.9352,
      longitude: 77.6245,
      distanceKm: 3.4,
      rating: 4.5,
      reviewCount: 96,
      isOpenNow: false,
      isFenced: false,
      fencingStatus: FencingStatus.notFenced,
      hasSmallDogArea: true,
      hasWaterStation: false,
      openingHours: '7:00 AM - 7:00 PM',
      description:
          'Quiet neighborhood park with dedicated small-breed play space, benches, and soft mulch ground.',
      amenities: ['Small Dog Area', 'Benches', 'Quiet'],
    ),
  ];

  static const List<DogCafe> _sampleCafes = [
    DogCafe(
      name: 'Bark & Brew Patio',
      distanceKm: 0.6,
      rating: 4.9,
      tag: 'Puppuccinos',
      fencingStatus: FencingStatus.partiallyFenced,
    ),
    DogCafe(
      name: 'The Green Paws Cafe',
      distanceKm: 1.4,
      rating: 4.7,
      tag: 'Garden Seating',
      fencingStatus: FencingStatus.fenced,
    ),
    DogCafe(
      name: 'Tailwag Espresso',
      distanceKm: 2.3,
      rating: 4.6,
      tag: 'Water Bowls',
      fencingStatus: FencingStatus.unknown,
    ),
  ];

  static const List<DogTrail> _sampleTrails = [
    DogTrail(
      name: 'Cedar Creek Loop',
      lengthKm: 3.2,
      difficulty: 'Easy',
      rating: 4.8,
      isOffLeash: true,
      fencingStatus: FencingStatus.notFenced,
    ),
    DogTrail(
      name: 'Meadow Ridge Path',
      lengthKm: 5.0,
      difficulty: 'Moderate',
      rating: 4.7,
      isOffLeash: false,
      fencingStatus: FencingStatus.unknown,
    ),
    DogTrail(
      name: 'Pinewood River Walk',
      lengthKm: 2.4,
      difficulty: 'Easy',
      rating: 4.6,
      isOffLeash: true,
      fencingStatus: FencingStatus.notFenced,
    ),
  ];

  final Set<String> _favoriteIds = {};

  List<DogPark> getParks({
    String query = '',
    bool fencedOnly = false,
    bool smallDogOnly = false,
    bool waterOnly = false,
    bool openNowOnly = false,
    double? maxDistanceKm,
  }) {
    final normalized = query.trim().toLowerCase();
    return _sampleParks.where((park) {
      if (fencedOnly && !park.isFenced) return false;
      if (smallDogOnly && !park.hasSmallDogArea) return false;
      if (waterOnly && !park.hasWaterStation) return false;
      if (openNowOnly && !park.isOpenNow) return false;
      if (maxDistanceKm != null && park.distanceKm > maxDistanceKm) return false;
      if (normalized.isEmpty) return true;
      return park.name.toLowerCase().contains(normalized) ||
          park.address.toLowerCase().contains(normalized) ||
          'park'.contains(normalized) ||
          'dog park'.contains(normalized) ||
          park.amenities.any((a) => a.toLowerCase().contains(normalized));
    }).toList();
  }

  List<DogCafe> getRecommendedCafes({
    String query = '',
    double? maxDistanceKm,
  }) {
    final normalized = query.trim().toLowerCase();
    return _sampleCafes.where((cafe) {
      if (maxDistanceKm != null && cafe.distanceKm > maxDistanceKm) return false;
      if (normalized.isEmpty) return true;
      return cafe.name.toLowerCase().contains(normalized) ||
          cafe.tag.toLowerCase().contains(normalized) ||
          'cafe'.contains(normalized) ||
          'pet-friendly cafe'.contains(normalized);
    }).toList();
  }

  List<DogTrail> getPopularTrails({
    String query = '',
    bool offLeashOnly = false,
    double? maxDistanceKm,
  }) {
    final normalized = query.trim().toLowerCase();
    return _sampleTrails.where((trail) {
      if (offLeashOnly && !trail.isOffLeash) return false;
      if (maxDistanceKm != null && trail.lengthKm > maxDistanceKm) return false;
      if (normalized.isEmpty) return true;
      return trail.name.toLowerCase().contains(normalized) ||
          trail.difficulty.toLowerCase().contains(normalized) ||
          'trail'.contains(normalized) ||
          (trail.isOffLeash && 'off-leash'.contains(normalized)) ||
          (!trail.isOffLeash && 'leashed'.contains(normalized));
    }).toList();
  }

  List<DogPark> getFavoriteParks() {
    return _sampleParks.where((park) => _favoriteIds.contains(park.id)).toList();
  }

  bool isFavorite(String parkId) => _favoriteIds.contains(parkId);

  void toggleFavorite(String parkId) {
    if (!_favoriteIds.remove(parkId)) {
      _favoriteIds.add(parkId);
    }
  }
}
