import 'package:flutter/material.dart';
import 'package:viora_bank/core/design_system/colors/app_colors.dart';
import 'package:viora_bank/core/design_system/widgets/viora_card.dart';

final class HomeGoalsPreviewCard extends StatelessWidget {
  const HomeGoalsPreviewCard({
    required this.onTap,
    super.key,
  });

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return VioraCard(
      child: InkWell(
        onTap: onTap,
        child: const Row(
          children: <Widget>[
            CircleAvatar(
              backgroundColor: AppColors.primarySoft,
              child: Text('✨'),
            ),
            SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Objetivos',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Guarde dinheiro para seus planos',
                    style: TextStyle(color: AppColors.muted),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded),
          ],
        ),
      ),
    );
  }
}
