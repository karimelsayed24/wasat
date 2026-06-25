class ChangePhone4ConfirmNewOTPParams {
  final String country_code;
  final String phone;
  final String code;

  ChangePhone4ConfirmNewOTPParams({
    required this.country_code,
    required this.phone,
    required this.code,
  });

  Map<String, dynamic> toJson() => {
    "country_code": country_code,
    "phone": phone,
    "code": code,
  };
}
