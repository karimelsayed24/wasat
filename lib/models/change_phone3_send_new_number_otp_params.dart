class ChangePhone3SendNewNumberOTPParams {
  final String country_code;
  final String phone;

  ChangePhone3SendNewNumberOTPParams({
    required this.country_code,
    required this.phone,
  });

  Map<String, dynamic> toJson() => {
    "country_code": country_code,
    "phone": phone,
  };
}
