class UserModel {
  final String id;
  final String name;
  final String ccpAccount;
  final String mobileNumber;
  final double balance;

  UserModel({
    required this.id,
    required this.name,
    required this.ccpAccount,
    required this.mobileNumber,
    required this.balance,
  });

  String get maskedCCP {
    if (ccpAccount.length > 8) {
      final start = ccpAccount.substring(0, 6);
      final end = ccpAccount.substring(ccpAccount.length - 2);
      return 'CCP $start****$end';
    }
    return 'CCP $ccpAccount';
  }

  UserModel copyWith({
    String? id,
    String? name,
    String? ccpAccount,
    String? mobileNumber,
    double? balance,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      ccpAccount: ccpAccount ?? this.ccpAccount,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      balance: balance ?? this.balance,
    );
  }
}
