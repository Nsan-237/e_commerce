class ReviewModel {
  final String id;
  final String userId;
  final String userName;
  final String userAvatar;
  final String productId;
  final double rating;
  final String comment;
  final DateTime createdAt;
  final List<String> images;

  const ReviewModel({
    required this.id,
    required this.userId,
    required this.userName,
    this.userAvatar = '',
    required this.productId,
    required this.rating,
    required this.comment,
    required this.createdAt,
    this.images = const [],
  });
}
