class Auth {
  final int id;
  final String username;
  final String token;

  Auth({
    required this.id,
    required this.username,
    required this.token,
  });

  factory Auth.fromJson(Map<String, dynamic> json) {
    return Auth(
      id: json['id'] ?? 0,
      username: json['username'] ?? '',
      token: json['token'] ?? '',
    );
  }
}
