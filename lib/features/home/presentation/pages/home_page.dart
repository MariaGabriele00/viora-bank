import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/app/dependency_injection/dependency_injection.dart';
import 'package:viora_bank/core/design_system/widgets/viora_empty_state.dart';
import 'package:viora_bank/features/home/presentation/cubit/home_cubit.dart';
import 'package:viora_bank/features/home/presentation/cubit/home_state.dart';
import 'package:viora_bank/features/home/presentation/widgets/home_balance_card.dart';
import 'package:viora_bank/features/home/presentation/widgets/home_credit_invoice_card.dart';
import 'package:viora_bank/features/home/presentation/widgets/home_goals_preview_card.dart';
import 'package:viora_bank/features/home/presentation/widgets/home_header.dart';
import 'package:viora_bank/features/home/presentation/widgets/home_quick_actions.dart';
import 'package:viora_bank/features/home/presentation/widgets/home_smart_summary_card.dart';
import 'package:viora_bank/features/payments/presentation/cubit/payment_cubit.dart';
import 'package:viora_bank/features/payments/presentation/pages/payment_page.dart';
import 'package:viora_bank/features/pix/presentation/cubit/pix_cubit.dart';
import 'package:viora_bank/features/pix/presentation/pages/pix_page.dart';

final class HomePage extends StatelessWidget {
  const HomePage({
    required this.onSelectTab,
    super.key,
  });

  final ValueChanged<int> onSelectTab;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (BuildContext context, HomeState state) {
            if (state is HomeLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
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
                  HomeHeader(
                    customerName: ready.overview.customerName,
                  ),
                  const SizedBox(height: 28),
                  HomeBalanceCard(
                    overview: ready.overview,
                    visible: ready.balanceVisible,
                    onToggle: context.read<HomeCubit>().toggleBalance,
                  ),
                  const SizedBox(height: 20),
                  HomeQuickActions(
                    onPix: () => _openPix(context),
                    onPayment: () => _openPayment(context),
                    onTransfer: () => _openPix(context),
                    onCards: () => onSelectTab(2),
                  ),
                  const SizedBox(height: 24),
                  HomeCreditInvoiceCard(
                    overview: ready.overview,
                    onTap: () => onSelectTab(2),
                  ),
                  const SizedBox(height: 16),
                  HomeGoalsPreviewCard(
                    onTap: () => onSelectTab(3),
                  ),
                  const SizedBox(height: 24),
                  _AccountSectionHeader(
                    onViewStatement: () => onSelectTab(1),
                  ),
                  const SizedBox(height: 8),
                  const HomeSmartSummaryCard(),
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

final class _AccountSectionHeader extends StatelessWidget {
  const _AccountSectionHeader({
    required this.onViewStatement,
  });

  final VoidCallback onViewStatement;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Text(
          'Sua conta',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w900,
              ),
        ),
        TextButton(
          onPressed: onViewStatement,
          child: const Text('Ver extrato'),
        ),
      ],
    );
  }
}
