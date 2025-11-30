enum TransactionType {
  virement,
  retraitGAB,
  paiementFacture,
  rechargeMobile,
  retraitSansCarte,
  depot,
}

class TransactionModel {
  final String id;
  final DateTime date;
  final TransactionType type;
  final double amount;
  final bool isDebit;
  final String? description;

  TransactionModel({
    required this.id,
    required this.date,
    required this.type,
    required this.amount,
    required this.isDebit,
    this.description,
  });

  String get typeLabel {
    switch (type) {
      case TransactionType.virement:
        return isDebit ? 'Virement Émis' : 'Virement Reçu';
      case TransactionType.retraitGAB:
        return 'Retrait GAB';
      case TransactionType.paiementFacture:
        return 'Paiement Facture';
      case TransactionType.rechargeMobile:
        return 'Recharge Mobile';
      case TransactionType.retraitSansCarte:
        return 'Retrait Sans Carte';
      case TransactionType.depot:
        return 'Dépôt';
    }
  }

  String get formattedDate {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  String get formattedTime {
    return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  String get formattedAmount {
    final sign = isDebit ? '-' : '+';
    return '$sign${amount.toStringAsFixed(2)} DZD';
  }
}
