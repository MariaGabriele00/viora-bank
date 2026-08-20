import 'package:flutter/material.dart';
import 'package:viora_bank/core/design_system/app_colors.dart';
import 'package:viora_bank/core/design_system/widgets.dart';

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
      appBar: AppBar(title: const Text('Perfil')),
      body: ListView(padding: const EdgeInsets.fromLTRB(20, 8, 20, 28), children: <Widget>[
        const VioraCard(child: Row(children: <Widget>[CircleAvatar(radius: 28, backgroundColor: AppColors.primarySoft, child: Text('MG', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w900))), SizedBox(width: 14), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[Text('Maria Gabriele', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)), SizedBox(height: 4), Text('Conta fictícia • 0027', style: TextStyle(color: AppColors.muted))]))])),
        const SizedBox(height: 18),
        VioraCard(child: Column(children: <Widget>[SwitchListTile(contentPadding: EdgeInsets.zero, value: _biometrics, onChanged: (bool value) => setState(() => _biometrics = value), title: const Text('Biometria simulada'), secondary: const Icon(Icons.fingerprint_rounded)), const Divider(), SwitchListTile(contentPadding: EdgeInsets.zero, value: _notifications, onChanged: (bool value) => setState(() => _notifications = value), title: const Text('Notificações'), secondary: const Icon(Icons.notifications_none_rounded)), const Divider(), const ListTile(contentPadding: EdgeInsets.zero, leading: Icon(Icons.shield_outlined), title: Text('Segurança'), subtitle: Text('Sessão e proteção visual simuladas'), trailing: Icon(Icons.chevron_right_rounded))])),
        const SizedBox(height: 18),
        const VioraCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[Text('Sobre o projeto', style: TextStyle(fontWeight: FontWeight.w900)), SizedBox(height: 8), Text('VioraBank é um aplicativo educacional de portfólio. Não é uma instituição financeira e não processa transações reais.', style: TextStyle(color: AppColors.muted, height: 1.5))])),
      ]),
    );
  }
}
