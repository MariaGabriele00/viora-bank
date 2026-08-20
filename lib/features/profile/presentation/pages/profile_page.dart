import 'package:flutter/material.dart';
import 'package:viora_bank/features/profile/presentation/widgets/profile_about_card.dart';
import 'package:viora_bank/features/profile/presentation/widgets/profile_header_card.dart';
import 'package:viora_bank/features/profile/presentation/widgets/profile_settings_card.dart';

final class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

final class _ProfilePageState extends State<ProfilePage> {
  bool _biometrics = true;
  bool _notifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: <Widget>[
          const ProfileHeaderCard(),
          const SizedBox(height: 18),
          ProfileSettingsCard(
            biometrics: _biometrics,
            notifications: _notifications,
            onBiometricsChanged: _setBiometrics,
            onNotificationsChanged: _setNotifications,
          ),
          const SizedBox(height: 18),
          const ProfileAboutCard(),
        ],
      ),
    );
  }

  void _setBiometrics(bool value) {
    setState(() {
      _biometrics = value;
    });
  }

  void _setNotifications(bool value) {
    setState(() {
      _notifications = value;
    });
  }
}
