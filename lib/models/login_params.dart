class LoginParams {
  final String country_code;
  final String phone;
  final String password;
  final String device_type;
  final String device_id;
  final String mac_address;
  final String preferred_locale;

  LoginParams({
    required this.country_code,
    required this.phone,
    required this.password,
    required this.device_type,
    required this.device_id,
    required this.mac_address,
    required this.preferred_locale,
  });

  Map<String, dynamic> toJson() => {
    "country_code": country_code,
    "phone": phone,
    "password": password,
    "device_type": device_type,
    "device_id": device_id,
    "mac_address": mac_address,
    "preferred_locale": preferred_locale,
  };
}
