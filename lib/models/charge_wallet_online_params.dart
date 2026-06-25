class ChargeWalletOnlineParams {
  final int amount;
  final String type;

  ChargeWalletOnlineParams({
    required this.amount,
    required this.type,
  });

  Map<String, dynamic> toJson() => {
    "amount": amount,
    "type": type,
  };
}
