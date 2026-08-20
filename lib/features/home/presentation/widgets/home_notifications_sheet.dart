import 'package:flutter/material.dart';

final class HomeNotificationsSheet extends StatelessWidget {
  const HomeNotificationsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Notificações',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
            ),
            const SizedBox(height: 18),
            const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                child: Icon(Icons.pix_rounded),
              ),
              title: Text('Pix recebido'),
              subtitle: Text(
                'Ana Souza enviou R\$ 1.250,00 para você.',
              ),
            ),
            const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                child: Icon(Icons.credit_card_rounded),
              ),
              title: Text('Fatura em andamento'),
              subtitle: Text(
                'Sua fatura atual está em R\$ 1.842,37.',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
