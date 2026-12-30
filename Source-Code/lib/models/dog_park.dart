enum FencingStatus {
  fenced,
  partiallyFenced,
  notFenced,
  unknown;

  String get label {
    switch (this) {
      case FencingStatus.fenced:
        return 'Fenced';
      case FencingStatus.partiallyFenced:
        return 'Partially Fenced';
      case FencingStatus.notFenced:
        return 'Not Fenced';
      case FencingStatus.unknown:
        return 'Unknown';
    }
  }

  String get description {
    switch (this) {
      case FencingStatus.fenced:
        return 'Fully fenced perimeter with secure entry gates.';
      case FencingStatus.partiallyFenced:
        return 'Only parts of the area are fenced. Supervise your dog near open edges.';
      case FencingStatus.notFenced:
        return 'Unfenced open area. Keep dogs under close control or on a leash.';
      case FencingStatus.unknown:
        return 'Fencing information is unavailable for this location.';
    }
  }
}

class DogPark {
  const DogPark({
    required this.id,
    required this.name,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.distanceKm,
    required this.rating,
    required this.reviewCount,
    required this.isOpenNow,
    required this.isFenced,
    required this.hasSmallDogArea,
    required this.hasWaterStation,
    required this.openingHours,
    required this.description,
    required this.amenities,
    this.fencingStatus = FencingStatus.unknown,
  });

  final String id;
  final String name;
  final String address;
  final double latitude;
  final double longitude;
  final double distanceKm;
  final double rating;
  final int reviewCount;
  final bool isOpenNow;
  final bool isFenced;
  final bool hasSmallDogArea;
  final bool hasWaterStation;
  final String openingHours;
  final String description;
  final List<String> amenities;
  final FencingStatus fencingStatus;
}
