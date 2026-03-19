class ProductModel {
  final String id;
  final String name;
  final String category;
  final String description;
  final double price;
  final double? originalPrice;
  final double rating;
  final int reviewCount;
  final List<String> images;
  final List<String> sizes;
  final List<String> colors;
  final bool isFavorite;
  final bool isFeatured;
  final bool isNew;
  final int stock;
  final String brand;

  const ProductModel({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    this.originalPrice,
    this.rating = 4.0,
    this.reviewCount = 0,
    required this.images,
    this.sizes = const [],
    this.colors = const [],
    this.isFavorite = false,
    this.isFeatured = false,
    this.isNew = false,
    this.stock = 10,
    this.brand = '',
  });

  double get discount => originalPrice != null
      ? ((originalPrice! - price) / originalPrice! * 100).roundToDouble()
      : 0;

  bool get hasDiscount => originalPrice != null && originalPrice! > price;

  ProductModel copyWith({bool? isFavorite}) {
    return ProductModel(
      id: id,
      name: name,
      category: category,
      description: description,
      price: price,
      originalPrice: originalPrice,
      rating: rating,
      reviewCount: reviewCount,
      images: images,
      sizes: sizes,
      colors: colors,
      isFavorite: isFavorite ?? this.isFavorite,
      isFeatured: isFeatured,
      isNew: isNew,
      stock: stock,
      brand: brand,
    );
  }
}
