class ForgetPasswordSendCodeParams {
  final String country_code;
  final String phone;

  ForgetPasswordSendCodeParams({
    required this.country_code,
    required this.phone,
  });

  Map<String, dynamic> toJson() => {
    "country_code": country_code,
    "phone": phone,
  };
}
