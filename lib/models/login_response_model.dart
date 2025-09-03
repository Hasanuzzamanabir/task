class LoginResponseModel {
  final String email;
  final String role;
  final String accessToken;
  final String refreshToken;
  LoginResponseModel({
    required this.email,
    required this.role,
    required this.accessToken,
    required this.refreshToken,
});
  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      email: json['email'] as String,
      role: json['role'] as String,
      accessToken: json['access_token'] as String,
      refreshToken: json['refresh_token'] as String,
    );
  }
}