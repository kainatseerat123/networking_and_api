class UserModel {
  final int id;
  final String name;
  final String username;
  final String email;
  final String phone;
  final String companyName;

  UserModel({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.companyName,
  });

  // Factory constructor to convert JSON Map into a Dart Object
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'Unknown Name',
      username: json['username'] ?? '',
      email: json['email'] ?? 'No email provided',
      phone: json['phone'] ?? 'No phone provided',
      // 'company' is a nested JSON object, so we safely dive into it:
      companyName: json['company']?['name'] ?? 'Independent',
    );
  }

  // Pure OOP Magic: Dynamic Avatar URL generator based on User ID
  String get avatarUrl => 'https://robohash.org/$id?set=set1';
}