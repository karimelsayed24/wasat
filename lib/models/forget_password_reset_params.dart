class ForgetPasswordResetParams {
  final String country_code;
  final String phone;
  final String code;
  final String password;

  ForgetPasswordResetParams({
    required this.country_code,
    required this.phone,
    required this.code,
    required this.password,
  });

  Map<String, dynamic> toJson() => {
    "country_code": country_code,
    "phone": phone,
    "code": code,
    "password": password,
  };
}
