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
}
