class ChangePhone2ConfirmOldOTPParams {
  final String country_code;
  final String phone;
  final String code;

  ChangePhone2ConfirmOldOTPParams({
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
