import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../models/account_model.dart';
import '../services/mock_data_service.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';

class VirementsScreen extends StatefulWidget {
  const VirementsScreen({super.key});

  @override
  State<VirementsScreen> createState() => _VirementsScreenState();
}

class _VirementsScreenState extends State<VirementsScreen> {
  final _beneficiaryController = TextEditingController();
  final _amountController = TextEditingController();
  final _motifController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  List<AccountModel> _savedBeneficiaries = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _savedBeneficiaries = MockDataService.instance.getSavedBeneficiaries();
  }

  @override
  void dispose() {
    _beneficiaryController.dispose();
    _amountController.dispose();
    _motifController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(AppConstants.virementsTitle),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Modèles sauvegardés
                  if (_savedBeneficiaries.isNotEmpty) ...[
                    const Text(
                      AppConstants.savedTemplatesTitle,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildSavedBeneficiaries(),
                    const SizedBox(height: 24),
                    const Divider(),
                    const SizedBox(height: 24),
                  ],

                  // Champ bénéficiaire
                  CustomTextField(
                    label: AppConstants.beneficiaryLabel,
                    hint: '00799999XXXXXXXXXXXXX (20 chiffres)',
                    controller: _beneficiaryController,
                    keyboardType: TextInputType.number,
                    maxLength: 20,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return AppConstants.fieldRequired;
                      }
                      if (value.length != AppConstants.ccpRipLength) {
                        return AppConstants.invalidCCP;
                      }
                      // Validation du préfixe RIP (00799999)
                      if (!value.startsWith('00799999')) {
                        return 'Le RIP doit commencer par 00799999';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  // Champ montant
                  CustomTextField(
                    label: AppConstants.amountLabel,
                    hint: '0.00',
                    controller: _amountController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return AppConstants.fieldRequired;
                      }
                      final amount = double.tryParse(
                        value.replaceAll(',', '.'),
                      );
                      if (amount == null || amount <= 0) {
                        return AppConstants.invalidAmount;
                      }
                      return null;
                    },
                    suffixIcon: const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Text(
                        AppConstants.currencyDZD,
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Champ motif
                  CustomTextField(
                    label: AppConstants.motifLabel,
                    hint: 'Ex: Loyer, Achat, etc.',
                    controller: _motifController,
                    maxLines: 2,
                  ),

                  const SizedBox(height: 32),

                  // Bouton valider
                  CustomButton(
                    text: AppConstants.validateButton,
                    onPressed: _isLoading ? null : _handleValidate,
                    isLoading: _isLoading,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSavedBeneficiaries() {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _savedBeneficiaries.length,
        itemBuilder: (context, index) {
          final beneficiary = _savedBeneficiaries[index];
          return GestureDetector(
            onTap: () {
              setState(() {
                _beneficiaryController.text = beneficiary.displayNumber;
              });
            },
            child: Container(
              width: 120,
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color:
                      _beneficiaryController.text == beneficiary.displayNumber
                      ? AppColors.primary
                      : AppColors.divider,
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.person,
                      color: AppColors.primary,
                      size: 24,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    beneficiary.displayName,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _handleValidate() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    _showConfirmationDialog();
  }

  void _showConfirmationDialog() {
    final amount = double.parse(_amountController.text.replaceAll(',', '.'));
    final pinController = TextEditingController();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text(
          AppConstants.confirmTransferTitle,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildConfirmationRow('Bénéficiaire', _beneficiaryController.text),
            const SizedBox(height: 12),
            _buildConfirmationRow(
              'Montant',
              '${amount.toStringAsFixed(2)} ${AppConstants.currencyDZD}',
            ),
            if (_motifController.text.isNotEmpty) ...[
              const SizedBox(height: 12),
              _buildConfirmationRow('Motif', _motifController.text),
            ],
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 16),
            const Text(
              AppConstants.enterAppPinMessage,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: pinController,
              obscureText: true,
              keyboardType: TextInputType.number,
              maxLength: 4,
              autofocus: true,
              decoration: InputDecoration(
                hintText: '****',
                counterText: '',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              pinController.dispose();
              Navigator.pop(context);
            },
            child: const Text(
              AppConstants.cancelButton,
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              final pin = pinController.text;
              if (pin.length == 4) {
                pinController.dispose();
                Navigator.pop(context);
                _processTransfer(pin);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(AppConstants.pinMustBe4Digits),
                    backgroundColor: AppColors.error,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            child: const Text(
              AppConstants.confirmButton,
              style: TextStyle(color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConfirmationRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 100,
          child: Text(
            '$label:',
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _processTransfer(String pin) async {
    setState(() {
      _isLoading = true;
    });

    try {
      final success = await MockDataService.instance.validateTransfer(
        beneficiary: _beneficiaryController.text,
        amount: double.parse(_amountController.text.replaceAll(',', '.')),
        pin: pin,
      );

      if (!mounted) return;

      if (success) {
        _showSuccessDialog();
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Une erreur est survenue'),
          backgroundColor: AppColors.error,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.success.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle,
                color: AppColors.success,
                size: 64,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              AppConstants.transferSuccessTitle,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            const Text(
              AppConstants.transferSuccessMessage,
              style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // Close dialog
                Navigator.pop(context); // Return to dashboard
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.success,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 12,
                ),
              ),
              child: const Text(
                AppConstants.okButton,
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
