class ChangeLanguageParams {
  final String device_id;
  final String device_type;
  final String mac_address;
  final String preferred_locale;

  ChangeLanguageParams({
    required this.device_id,
    required this.device_type,
    required this.mac_address,
    required this.preferred_locale,
  });

  Map<String, dynamic> toJson() => {
    "device_id": device_id,
    "device_type": device_type,
    "mac_address": mac_address,
    "preferred_locale": preferred_locale,
  };
}
