class User {
  final int id;
  final String name;
  final String username;
  final String email;
  final String city;
  final String company;

  User({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.city,
    required this.company,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      username: json['username'],
      email: json['email'],
      city: json['address']['city'],
      company: json['company']['name'],
    );
  }
}