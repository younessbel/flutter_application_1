class AccountModel {
  final String ccpNumber;
  final String? rip;
  final String? holderName;

  AccountModel({required this.ccpNumber, this.rip, this.holderName});

  String get displayNumber {
    return rip ?? ccpNumber;
  }

  String get displayName {
    return holderName ?? 'Bénéficiaire';
  }
}
