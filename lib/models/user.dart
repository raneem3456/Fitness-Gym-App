class User {
  final int id;
  final String email;
  final String name;
  final String membershipStatus;
  final String membershipEnd;

  User({
    required this.id,
    required this.email,
    required this.name,
    required this.membershipStatus,
    required this.membershipEnd,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      name: json['name'],
      membershipStatus: json['membershipStatus'],
      membershipEnd: json['membershipEnd'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'membershipStatus': membershipStatus,
      'membershipEnd': membershipEnd,
    };
  }
}
