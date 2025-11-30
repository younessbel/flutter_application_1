import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../models/user_model.dart';
import '../services/mock_data_service.dart';
import '../widgets/balance_card.dart';
import '../widgets/service_grid_item.dart';
import 'historique_screen.dart';
import 'settings_screen.dart';
import 'virements_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;
  late UserModel _user;

  @override
  void initState() {
    super.initState();
    _user = MockDataService.instance.getUserInfo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: _buildBody(),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildBody() {
    switch (_currentIndex) {
      case 0:
        return _buildHomeContent();
      case 1:
        return _buildNotificationsContent();
      case 2:
        return _buildTransactionsContent();
      case 3:
        return const SettingsScreen();
      default:
        return _buildHomeContent();
    }
  }

  Widget _buildHomeContent() {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              _buildHeader(),

              const SizedBox(height: 24),

              // Balance Card
              BalanceCard(balance: _user.balance),

              const SizedBox(height: 32),

              // Services Title
              const Text(
                'Services',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: 16),

              // Services Grid
              _buildServicesGrid(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${AppConstants.welcomeMessage},',
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _user.name,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _user.maskedCCP,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Icon(
            Icons.account_balance,
            color: Colors.black87,
            size: 24,
          ),
        ),
      ],
    );
  }

  Widget _buildServicesGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.1,
      children: [
        ServiceGridItem(
          icon: Icons.account_balance_wallet,
          label: AppConstants.consultationCompte,
          onTap: () {
            _showComingSoonDialog('Consultation Compte');
          },
        ),
        ServiceGridItem(
          icon: Icons.swap_horiz,
          label: AppConstants.virements,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const VirementsScreen()),
            );
          },
        ),
        ServiceGridItem(
          icon: Icons.credit_card,
          label: AppConstants.blocageDeblocageCarte,
          iconColor: AppColors.error,
          onTap: () {
            _showComingSoonDialog('Blocage/Déblocage Carte');
          },
        ),
        ServiceGridItem(
          icon: Icons.receipt_long,
          label: AppConstants.miniReleve,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const HistoriqueScreen()),
            );
          },
        ),
        ServiceGridItem(
          icon: Icons.payment,
          label: AppConstants.paiements,
          iconColor: AppColors.info,
          onTap: () {
            _showComingSoonDialog('Paiements');
          },
        ),
        ServiceGridItem(
          icon: Icons.phone_android,
          label: AppConstants.recharges,
          iconColor: AppColors.success,
          onTap: () {
            _showComingSoonDialog('Recharges');
          },
        ),
        ServiceGridItem(
          icon: Icons.credit_card_off,
          label: AppConstants.retraitSansCarte,
          onTap: () {
            _showComingSoonDialog('Retrait Sans Carte');
          },
        ),
        ServiceGridItem(
          icon: Icons.location_on,
          label: AppConstants.geoLocalisation,
          iconColor: AppColors.error,
          onTap: () {
            _showComingSoonDialog('Géo-localisation');
          },
        ),
      ],
    );
  }

  Widget _buildNotificationsContent() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              AppConstants.notificationsTab,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.notifications_none,
                      size: 80,
                      color: AppColors.textDisabled,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Aucune notification',
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionsContent() {
    return const HistoriqueScreen();
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: (index) {
        setState(() {
          _currentIndex = index;
        });
      },
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: AppConstants.homeTab,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.notifications),
          label: AppConstants.notificationsTab,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.receipt),
          label: AppConstants.transactionsTab,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: AppConstants.profileTab,
        ),
      ],
    );
  }

  void _showComingSoonDialog(String feature) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Prochainement'),
        content: Text(
          'La fonctionnalité "$feature" sera disponible prochainement.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              AppConstants.okButton,
              style: TextStyle(color: AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}
