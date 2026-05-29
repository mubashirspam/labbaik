class FoodCategory {
  final String id;
  final String name;
  final String? description;
  final String? image;
  final String? status;
  final String? serviceId;

  const FoodCategory({
    required this.id,
    required this.name,
    this.description,
    this.image,
    this.status,
    this.serviceId,
  });
}
