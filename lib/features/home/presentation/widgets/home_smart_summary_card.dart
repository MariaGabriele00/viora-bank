import 'package:flutter/material.dart';
import 'package:viora_bank/core/design_system/colors/app_colors.dart';
import 'package:viora_bank/core/design_system/widgets/viora_card.dart';

final class HomeSmartSummaryCard extends StatelessWidget {
  const HomeSmartSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const VioraCard(
      child: Row(
        children: <Widget>[
          CircleAvatar(
            backgroundColor: AppColors.primarySoft,
            child: Icon(
              Icons.auto_graph_rounded,
              color: AppColors.primary,
            ),
          ),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Resumo inteligente',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                SizedBox(height: 4),
                Text(
                  'Você recebeu mais do que gastou nesta semana.',
                  style: TextStyle(color: AppColors.muted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
