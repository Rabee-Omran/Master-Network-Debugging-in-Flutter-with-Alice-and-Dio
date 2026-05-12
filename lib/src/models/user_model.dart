class User {
  final int? id;
  String name;
  String username;
  String email;
  String phone;
  String website;

  User({
    this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.website,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json['id'] == null ? null : (json['id'] as int),
    name: json['name'] ?? '',
    username: json['username'] ?? '',
    email: json['email'] ?? '',
    phone: json['phone'] ?? '',
    website: json['website'] ?? '',
  );

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {
      'name': name,
      'username': username,
      'email': email,
      'phone': phone,
      'website': website,
    };
    if (id != null) map['id'] = id;
    return map;
  }
}
