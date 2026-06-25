class RegisterParams {
  final String name;
  final String country_code;
  final String phone;
  final String password;
  final String password_confirmation;
  final bool accept_terms;

  // ── Provider flavor only (escrow payout details + public profile) ──
  final String? bio;
  final String? bank_name;
  final String? account_number;
  final String? iban;

  RegisterParams({
    required this.name,
    required this.country_code,
    required this.phone,
    required this.password,
    required this.password_confirmation,
    required this.accept_terms,
    this.bio,
    this.bank_name,
    this.account_number,
    this.iban,
  });

  Map<String, dynamic> toJson() => {
    "name": name,
    "country_code": country_code,
    "phone": phone,
    "password": password,
    "password_confirmation": password_confirmation,
    "accept_terms": accept_terms,
    if (bio != null) "bio": bio,
    if (bank_name != null) "bank_name": bank_name,
    if (account_number != null) "account_number": account_number,
    if (iban != null) "iban": iban,
  };
}
