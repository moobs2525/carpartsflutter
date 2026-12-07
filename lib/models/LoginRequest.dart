class LoginRequest {

  final String username;
  final String password;

  const LoginRequest({
    required this.username,
    required this.password
  });

  Map<String, dynamic> toJson() {
    return {
      "Username" : username,
      "Password" : password
    };
  }
}