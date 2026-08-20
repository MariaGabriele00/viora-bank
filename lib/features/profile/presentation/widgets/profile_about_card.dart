import 'package:flutter/material.dart';
import 'package:viora_bank/core/design_system/colors/app_colors.dart';
import 'package:viora_bank/core/design_system/widgets/viora_card.dart';

final class ProfileAboutCard extends StatelessWidget {
  const ProfileAboutCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const VioraCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Sobre o projeto',
            style: TextStyle(fontWeight: FontWeight.w900),
          ),
          SizedBox(height: 8),
          Text(
            'VioraBank é um aplicativo educacional de portfólio. Não é uma instituição financeira e não processa transações reais.',
            style: TextStyle(
              color: AppColors.muted,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
