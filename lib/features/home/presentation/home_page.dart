import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/app/dependencies.dart';
import 'package:viora_bank/core/design_system/app_colors.dart';
import 'package:viora_bank/core/design_system/widgets.dart';
import 'package:viora_bank/core/formatters/currency_formatter.dart';
import 'package:viora_bank/features/home/domain/account_overview.dart';
import 'package:viora_bank/features/home/presentation/home_cubit.dart';
import 'package:viora_bank/features/payments/presentation/payment_cubit.dart';
import 'package:viora_bank/features/payments/presentation/payment_page.dart';
import 'package:viora_bank/features/pix/presentation/pix_cubit.dart';
import 'package:viora_bank/features/pix/presentation/pix_page.dart';

final class HomePage extends StatelessWidget {
  const HomePage({required this.onSelectTab, super.key});

  final ValueChanged<int> onSelectTab;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (BuildContext context, HomeState state) {
            if (state is HomeLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is HomeFailure) {
              return VioraEmptyState(
                icon: Icons.cloud_off_outlined,
                title: 'Não foi possível carregar sua conta',
                message: state.message,
              );
            }
            final ready = state as HomeReady;
            return RefreshIndicator(
              onRefresh: context.read<HomeCubit>().load,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
                children: <Widget>[
                  _Header(name: ready.overview.customerName),
                  const SizedBox(height: 28),
                  _BalanceCard(
                    overview: ready.overview,
                    visible: ready.balanceVisible,
                    onToggle: context.read<HomeCubit>().toggleBalance,
                  ),
                  const SizedBox(height: 20),
                  _QuickActions(
                    onPix: () => _openPix(context),
                    onPayment: () => _openPayment(context),
                    onTransfer: () => _openPix(context),
                    onCards: () => onSelectTab(2),
                  ),
                  const SizedBox(height: 24),
                  _InvoiceCard(
                      overview: ready.overview, onTap: () => onSelectTab(2)),
                  const SizedBox(height: 16),
                  _GoalsPreview(onTap: () => onSelectTab(3)),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Text(
                        'Sua conta',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w900,
                            ),
                      ),
                      TextButton(
                        onPressed: () => onSelectTab(1),
                        child: const Text('Ver extrato'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const VioraCard(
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
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> _openPix(BuildContext context) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => BlocProvider<PixCubit>(
          create: (_) => getIt<PixCubit>(),
          child: const PixPage(),
        ),
      ),
    );
    if (!context.mounted) {
      return;
    }
    await context.read<HomeCubit>().load();
  }

  Future<void> _openPayment(BuildContext context) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => BlocProvider<PaymentCubit>(
          create: (_) => getIt<PaymentCubit>(),
          child: const PaymentPage(),
        ),
      ),
    );
    if (!context.mounted) {
      return;
    }
    await context.read<HomeCubit>().load();
  }
}

final class _Header extends StatelessWidget {
  const _Header({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final firstName = name.split(' ').first;
    return Row(
      children: <Widget>[
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Center(
            child: Text(
              'V',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text('Boa tarde', style: TextStyle(color: AppColors.muted)),
              Text(
                firstName,
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () => showModalBottomSheet<void>(
            context: context,
            showDragHandle: true,
            builder: (_) => const _NotificationsSheet(),
          ),
          icon: const Badge(
            smallSize: 8,
            child: Icon(Icons.notifications_none_rounded),
          ),
        ),
      ],
    );
  }
}

final class _BalanceCard extends StatelessWidget {
  const _BalanceCard({
    required this.overview,
    required this.visible,
    required this.onToggle,
  });

  final AccountOverview overview;
  final bool visible;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[AppColors.primary, AppColors.primaryDark],
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              const Expanded(
                child: Text(
                  'Saldo disponível',
                  style: TextStyle(color: Colors.white70),
                ),
              ),
              IconButton(
                onPressed: onToggle,
                color: Colors.white,
                icon: Icon(
                  visible
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            visible
                ? CurrencyFormatter.format(overview.balance.cents)
                : 'R\$ ••••••',
            key: const Key('balanceText'),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 34,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Conta •••• ${overview.accountSuffix}',
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}

final class _QuickActions extends StatelessWidget {
  const _QuickActions({
    required this.onPix,
    required this.onPayment,
    required this.onTransfer,
    required this.onCards,
  });

  final VoidCallback onPix;
  final VoidCallback onPayment;
  final VoidCallback onTransfer;
  final VoidCallback onCards;

  @override
  Widget build(BuildContext context) {
    final actions = <_ActionData>[
      _ActionData('Pix', Icons.pix_rounded, onPix),
      _ActionData('Pagar', Icons.barcode_reader, onPayment),
      _ActionData('Transferir', Icons.swap_horiz_rounded, onTransfer),
      _ActionData('Cartões', Icons.credit_card_rounded, onCards),
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: actions
          .map(
            (_ActionData action) => InkWell(
              onTap: action.onTap,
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
                      child: Icon(action.icon, color: AppColors.primary),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      action.label,
                      style: const TextStyle(
                          fontSize: 12, fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
            ),
          )
          .toList(growable: false),
    );
  }
}

final class _ActionData {
  const _ActionData(this.label, this.icon, this.onTap);

  final String label;
  final IconData icon;
  final VoidCallback onTap;
}

final class _InvoiceCard extends StatelessWidget {
  const _InvoiceCard({required this.overview, required this.onTap});

  final AccountOverview overview;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final used = overview.creditInvoice.cents / overview.creditLimit.cents;
    return VioraCard(
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Row(
              children: <Widget>[
                Icon(Icons.credit_card_rounded, color: AppColors.primary),
                SizedBox(width: 8),
                Text('Cartão de crédito',
                    style: TextStyle(fontWeight: FontWeight.w800)),
                Spacer(),
                Icon(Icons.chevron_right_rounded),
              ],
            ),
            const SizedBox(height: 22),
            const Text('Fatura atual',
                style: TextStyle(color: AppColors.muted)),
            const SizedBox(height: 4),
            Text(
              CurrencyFormatter.format(overview.creditInvoice.cents),
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(99),
              child: LinearProgressIndicator(
                minHeight: 8,
                value: used,
                backgroundColor: AppColors.primarySoft,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              '${CurrencyFormatter.format(overview.availableLimit.cents)} de limite disponível',
              style: const TextStyle(color: AppColors.muted, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}

final class _GoalsPreview extends StatelessWidget {
  const _GoalsPreview({required this.onTap});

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
                  Text('Objetivos',
                      style: TextStyle(fontWeight: FontWeight.w800)),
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

final class _NotificationsSheet extends StatelessWidget {
  const _NotificationsSheet();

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
              leading: CircleAvatar(child: Icon(Icons.pix_rounded)),
              title: Text('Pix recebido'),
              subtitle: Text('Ana Souza enviou R\$ 1.250,00 para você.'),
            ),
            const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(child: Icon(Icons.credit_card_rounded)),
              title: Text('Fatura em andamento'),
              subtitle: Text('Sua fatura atual está em R\$ 1.842,37.'),
            ),
          ],
        ),
      ),
    );
  }
}
