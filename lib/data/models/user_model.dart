class UserModel {
  final String id;
  String name;
  String email;
  String phone;
  String avatar;
  String bio;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.phone = '',
    this.avatar = '',
    this.bio = '',
  });
}
