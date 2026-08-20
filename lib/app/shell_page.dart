import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/app/dependencies.dart';
import 'package:viora_bank/features/cards/presentation/cards_cubit.dart';
import 'package:viora_bank/features/cards/presentation/cards_page.dart';
import 'package:viora_bank/features/goals/presentation/goals_cubit.dart';
import 'package:viora_bank/features/goals/presentation/goals_page.dart';
import 'package:viora_bank/features/home/presentation/home_cubit.dart';
import 'package:viora_bank/features/home/presentation/home_page.dart';
import 'package:viora_bank/features/profile/presentation/profile_page.dart';
import 'package:viora_bank/features/transactions/presentation/transactions_cubit.dart';
import 'package:viora_bank/features/transactions/presentation/transactions_page.dart';

final class ShellPage extends StatefulWidget {
  const ShellPage({super.key});

  @override
  State<ShellPage> createState() => _ShellPageState();
}

final class _ShellPageState extends State<ShellPage> {
  late final HomeCubit _homeCubit;
  late final TransactionsCubit _transactionsCubit;
  late final CardsCubit _cardsCubit;
  late final GoalsCubit _goalsCubit;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _homeCubit = getIt<HomeCubit>();
    _transactionsCubit = getIt<TransactionsCubit>();
    _cardsCubit = getIt<CardsCubit>();
    _goalsCubit = getIt<GoalsCubit>();
    unawaited(_homeCubit.load());
    unawaited(_transactionsCubit.load());
    unawaited(_cardsCubit.load());
    unawaited(_goalsCubit.load());
  }

  @override
  void dispose() {
    unawaited(_homeCubit.close());
    unawaited(_transactionsCubit.close());
    unawaited(_cardsCubit.close());
    unawaited(_goalsCubit.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: <Widget>[
          BlocProvider<HomeCubit>.value(
            value: _homeCubit,
            child: HomePage(onSelectTab: _selectTab),
          ),
          BlocProvider<TransactionsCubit>.value(
            value: _transactionsCubit,
            child: const TransactionsPage(),
          ),
          BlocProvider<CardsCubit>.value(
            value: _cardsCubit,
            child: const CardsPage(),
          ),
          BlocProvider<GoalsCubit>.value(
            value: _goalsCubit,
            child: const GoalsPage(),
          ),
          const ProfilePage(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _selectTab,
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Início',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long_rounded),
            label: 'Extrato',
          ),
          NavigationDestination(
            icon: Icon(Icons.credit_card_outlined),
            selectedIcon: Icon(Icons.credit_card_rounded),
            label: 'Cartões',
          ),
          NavigationDestination(
            icon: Icon(Icons.flag_outlined),
            selectedIcon: Icon(Icons.flag_rounded),
            label: 'Objetivos',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }

  void _selectTab(int index) {
    setState(() => _index = index);
    if (index == 0) {
      unawaited(_homeCubit.load());
      return;
    }
    if (index == 1) {
      unawaited(_transactionsCubit.load());
      return;
    }
    if (index == 2) {
      unawaited(_cardsCubit.load());
      return;
    }
    if (index == 3) {
      unawaited(_goalsCubit.load());
    }
  }
}
