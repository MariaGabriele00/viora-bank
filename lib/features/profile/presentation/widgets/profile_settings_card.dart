import 'package:flutter/material.dart';
import 'package:viora_bank/core/design_system/widgets/viora_card.dart';

final class ProfileSettingsCard extends StatelessWidget {
  const ProfileSettingsCard({
    required this.biometrics,
    required this.notifications,
    required this.onBiometricsChanged,
    required this.onNotificationsChanged,
    super.key,
  });

  final bool biometrics;
  final bool notifications;
  final ValueChanged<bool> onBiometricsChanged;
  final ValueChanged<bool> onNotificationsChanged;

  @override
  Widget build(BuildContext context) {
    return VioraCard(
      child: Column(
        children: <Widget>[
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: biometrics,
            onChanged: onBiometricsChanged,
            title: const Text('Biometria simulada'),
            secondary: const Icon(Icons.fingerprint_rounded),
          ),
          const Divider(),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: notifications,
            onChanged: onNotificationsChanged,
            title: const Text('Notificações'),
            secondary:
                const Icon(Icons.notifications_none_rounded),
          ),
          const Divider(),
          const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.shield_outlined),
            title: Text('Segurança'),
            subtitle: Text(
              'Sessão e proteção visual simuladas',
            ),
            trailing: Icon(Icons.chevron_right_rounded),
          ),
        ],
      ),
    );
  }
}
