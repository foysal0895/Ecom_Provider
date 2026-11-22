import 'package:ecom_craftybey/app/app_colors.dart';
import 'package:ecom_craftybey/app/providers/auth_controller.dart';
import 'package:ecom_craftybey/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:ecom_craftybey/features/shared/providers/main_nav_holder_provider.dart';
import 'package:ecom_craftybey/features/shared/widgets/show_snack_bar_message.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  static const String name = '/account';

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  @override
  void initState() {
    super.initState();
    if (AuthController.user == null) {
      _loadUserData();
    }
  }

  Future<void> _loadUserData() async {
    await AuthController.getUserData();
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = AuthController.user;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (_, _) => _backToHome(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Account Profile'),
          leading: IconButton(
            onPressed: _backToHome,
            icon: const Icon(Icons.arrow_back_ios),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const SizedBox(height: 16),
              CircleAvatar(
                radius: 44,
                backgroundColor: AppColors.themeColor.withAlpha(50),
                child: Text(
                  user?.firstName.isNotEmpty == true
                      ? user!.firstName[0].toUpperCase()
                      : 'U',
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: AppColors.themeColor,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                '${user?.firstName ?? 'Demo'} ${user?.lastName ?? 'User'}',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                user?.email ?? 'demo@craftybay.com',
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 24),
              Card(
                elevation: 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.person_outline,
                          color: AppColors.themeColor),
                      title: const Text('First Name'),
                      subtitle: Text(user?.firstName ?? 'Demo'),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.person_outline,
                          color: AppColors.themeColor),
                      title: const Text('Last Name'),
                      subtitle: Text(user?.lastName ?? 'User'),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.email_outlined,
                          color: AppColors.themeColor),
                      title: const Text('Email'),
                      subtitle: Text(user?.email ?? 'demo@craftybay.com'),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.location_city_outlined,
                          color: AppColors.themeColor),
                      title: const Text('City'),
                      subtitle: Text(user?.city ?? 'Dhaka'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Card(
                elevation: 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.shopping_bag_outlined,
                          color: AppColors.themeColor),
                      title: const Text('My Orders'),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        showSnackBarMessage(context, 'Orders feature demo');
                      },
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.location_on_outlined,
                          color: AppColors.themeColor),
                      title: const Text('Shipping Address'),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        showSnackBarMessage(context, 'Address feature demo');
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade50,
                    foregroundColor: Colors.red,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: _onTapLogout,
                  icon: const Icon(Icons.logout),
                  label: const Text(
                    'Logout',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _backToHome() {
    context.read<MainNavHolderProvider>().backToHome();
  }

  Future<void> _onTapLogout() async {
    await AuthController.clearUserData();
    if (mounted == false) return;
    showSnackBarMessage(context, 'Logged out successfully');
    context.read<MainNavHolderProvider>().backToHome();
    Navigator.pushNamedAndRemoveUntil(
      context,
      SignInScreen.name,
      (route) => false,
    );
  }
}
