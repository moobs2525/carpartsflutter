// Represents the login credentials sent from Flutter to the API.
class LoginRequest {

  final String username;
  final String password;

  // Constructor requiring both username and password.
  const LoginRequest({
    required this.username,
    required this.password
  });

  // Converts the LoginRequest object into a map matching the API's expected JSON structure.
  Map<String, dynamic> toJson() {
    return {
      "_Username" : username,
      "_Password" : password
    };
  }
}