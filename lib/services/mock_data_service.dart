import '../models/account_model.dart';
import '../models/transaction_model.dart';
import '../models/user_model.dart';

class MockDataService {
  MockDataService._();
  static final MockDataService instance = MockDataService._();

  // Données utilisateur mockées
  UserModel getUserInfo() {
    return UserModel(
      id: '1',
      name: 'Mohammed Amine',
      ccpAccount: '1234567890',
      mobileNumber: '+213 555 123 456',
      balance: 125750.50,
    );
  }

  Future<double> getBalance() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return 125750.50;
  }

  // Transactions mockées
  List<TransactionModel> getTransactions() {
    final now = DateTime.now();
    return [
      TransactionModel(
        id: '1',
        date: now.subtract(const Duration(hours: 2)),
        type: TransactionType.virement,
        amount: 5000.00,
        isDebit: true,
        description: 'Virement à Ahmed',
      ),
      TransactionModel(
        id: '2',
        date: now.subtract(const Duration(days: 1)),
        type: TransactionType.retraitGAB,
        amount: 10000.00,
        isDebit: true,
        description: 'Retrait GAB Centre-ville',
      ),
      TransactionModel(
        id: '3',
        date: now.subtract(const Duration(days: 2)),
        type: TransactionType.rechargeMobile,
        amount: 1000.00,
        isDebit: true,
        description: 'Recharge Mobilis',
      ),
      TransactionModel(
        id: '4',
        date: now.subtract(const Duration(days: 3)),
        type: TransactionType.paiementFacture,
        amount: 3500.00,
        isDebit: true,
        description: 'SEAAL Facture Eau',
      ),
      TransactionModel(
        id: '5',
        date: now.subtract(const Duration(days: 5)),
        type: TransactionType.virement,
        amount: 25000.00,
        isDebit: false,
        description: 'Virement de Salaire',
      ),
      TransactionModel(
        id: '6',
        date: now.subtract(const Duration(days: 7)),
        type: TransactionType.retraitSansCarte,
        amount: 8000.00,
        isDebit: true,
        description: 'Retrait Sans Carte',
      ),
      TransactionModel(
        id: '7',
        date: now.subtract(const Duration(days: 10)),
        type: TransactionType.depot,
        amount: 50000.00,
        isDebit: false,
        description: 'Dépôt Bureau de Poste',
      ),
      TransactionModel(
        id: '8',
        date: now.subtract(const Duration(days: 12)),
        type: TransactionType.virement,
        amount: 15000.00,
        isDebit: true,
        description: 'Virement Loyer',
      ),
      TransactionModel(
        id: '9',
        date: now.subtract(const Duration(days: 15)),
        type: TransactionType.paiementFacture,
        amount: 4200.00,
        isDebit: true,
        description: 'Algérie Télécom',
      ),
      TransactionModel(
        id: '10',
        date: now.subtract(const Duration(days: 18)),
        type: TransactionType.rechargeMobile,
        amount: 500.00,
        isDebit: true,
        description: 'Recharge Ooredoo',
      ),
    ];
  }

  // Bénéficiaires sauvegardés (templates)
  List<AccountModel> getSavedBeneficiaries() {
    return [
      AccountModel(
        ccpNumber: '0079999912345678901',
        rip: '0079999912345678901',
        holderName: 'Ahmed Benali',
      ),
      AccountModel(
        ccpNumber: '0079999998765432109',
        rip: '0079999998765432109',
        holderName: 'Fatima Zahra',
      ),
      AccountModel(
        ccpNumber: '0079999955566677788',
        rip: '0079999955566677788',
        holderName: 'Karim Mansouri',
      ),
    ];
  }

  // Validation de virement (simulée)
  Future<bool> validateTransfer({
    required String beneficiary,
    required double amount,
    required String pin,
  }) async {
    await Future.delayed(const Duration(seconds: 2));
    // Validation simulée - toujours succès pour la démo
    return pin.length == 4;
  }

  // Validation login
  Future<bool> validateLogin({
    required String identifier,
    required String pin,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    // Login simulé - accepte n'importe quel identifiant avec PIN à 4 chiffres
    return identifier.isNotEmpty && pin.length == 4;
  }

  // Appareils connectés (mockés)
  List<Map<String, dynamic>> getConnectedDevices() {
    return [
      {
        'deviceName': 'Samsung Galaxy A54',
        'lastLogin': DateTime.now().subtract(const Duration(minutes: 5)),
        'isCurrentDevice': true,
      },
      {
        'deviceName': 'iPhone 13',
        'lastLogin': DateTime.now().subtract(const Duration(days: 3)),
        'isCurrentDevice': false,
      },
    ];
  }
}
