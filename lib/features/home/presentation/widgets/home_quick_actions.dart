import 'package:flutter/material.dart';
import 'package:viora_bank/core/design_system/colors/app_colors.dart';

final class HomeQuickActions extends StatelessWidget {
  const HomeQuickActions({
    required this.onPix,
    required this.onPayment,
    required this.onTransfer,
    required this.onCards,
    super.key,
  });

  final VoidCallback onPix;
  final VoidCallback onPayment;
  final VoidCallback onTransfer;
  final VoidCallback onCards;

  @override
  Widget build(BuildContext context) {
    final actions = <_QuickActionData>[
      _QuickActionData('Pix', Icons.pix_rounded, onPix),
      _QuickActionData('Pagar', Icons.barcode_reader, onPayment),
      _QuickActionData(
        'Transferir',
        Icons.swap_horiz_rounded,
        onTransfer,
      ),
      _QuickActionData(
        'Cartões',
        Icons.credit_card_rounded,
        onCards,
      ),
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: actions
          .map(
            (_QuickActionData action) => _QuickAction(
              data: action,
            ),
          )
          .toList(growable: false),
    );
  }
}

final class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.data,
  });

  final _QuickActionData data;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: data.onTap,
      borderRadius: BorderRadius.circular(18),
      child: SizedBox(
        width: 76,
        child: Column(
          children: <Widget>[
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: AppColors.primarySoft,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                data.icon,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              data.label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

final class _QuickActionData {
  const _QuickActionData(
    this.label,
    this.icon,
    this.onTap,
  );

  final String label;
  final IconData icon;
  final VoidCallback onTap;
}
