import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../models/transaction_model.dart';

class TransactionItem extends StatelessWidget {
  final TransactionModel transaction;

  const TransactionItem({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icône
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: _getIconBackgroundColor().withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(_getIcon(), color: _getIconBackgroundColor(), size: 24),
          ),
          const SizedBox(width: 16),

          // Détails
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.typeLabel,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${transaction.formattedDate} à ${transaction.formattedTime}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                if (transaction.description != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    transaction.description!,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ],
            ),
          ),

          // Montant
          Text(
            transaction.formattedAmount,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: transaction.isDebit ? AppColors.error : AppColors.success,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIcon() {
    switch (transaction.type) {
      case TransactionType.virement:
        return transaction.isDebit ? Icons.arrow_upward : Icons.arrow_downward;
      case TransactionType.retraitGAB:
        return Icons.atm;
      case TransactionType.paiementFacture:
        return Icons.receipt_long;
      case TransactionType.rechargeMobile:
        return Icons.phone_android;
      case TransactionType.retraitSansCarte:
        return Icons.credit_card_off;
      case TransactionType.depot:
        return Icons.add_circle_outline;
    }
  }

  Color _getIconBackgroundColor() {
    return transaction.isDebit ? AppColors.error : AppColors.success;
  }
}
