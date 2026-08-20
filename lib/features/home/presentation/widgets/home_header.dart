import 'package:flutter/material.dart';
import 'package:viora_bank/core/design_system/colors/app_colors.dart';
import 'package:viora_bank/features/home/presentation/widgets/home_notifications_sheet.dart';

final class HomeHeader extends StatelessWidget {
  const HomeHeader({
    required this.customerName,
    super.key,
  });

  final String customerName;

  @override
  Widget build(BuildContext context) {
    final firstName = _firstName;

    return Row(
      children: <Widget>[
        _CustomerAvatar(
          initial: _initial,
        ),
        const SizedBox(width: 14),
        Expanded(
          child: _CustomerGreeting(
            firstName: firstName,
          ),
        ),
        _NotificationsButton(
          onPressed: () => _showNotifications(context),
        ),
      ],
    );
  }

  String get _firstName {
    final normalizedName = customerName.trim();

    if (normalizedName.isEmpty) {
      return 'Cliente';
    }

    return normalizedName.split(RegExp(r'\s+')).first;
  }

  String get _initial {
    final firstName = _firstName;

    if (firstName == 'Cliente') {
      return 'V';
    }

    return firstName[0].toUpperCase();
  }

  void _showNotifications(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      useSafeArea: true,
      builder: (_) => const HomeNotificationsSheet(),
    );
  }
}

final class _CustomerAvatar extends StatelessWidget {
  const _CustomerAvatar({
    required this.initial,
  });

  final String initial;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.12),
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.16),
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        initial,
        style: const TextStyle(
          color: AppColors.primary,
          fontSize: 19,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

final class _CustomerGreeting extends StatelessWidget {
  const _CustomerGreeting({
    required this.firstName,
  });

  final String firstName;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'Boa tarde,',
          style: TextStyle(
            color: Colors.black.withValues(alpha: 0.52),
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          firstName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: AppColors.text,
            fontSize: 19,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.4,
          ),
        ),
      ],
    );
  }
}

final class _NotificationsButton extends StatelessWidget {
  const _NotificationsButton({
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withValues(alpha: 0.035),
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: const SizedBox(
          width: 46,
          height: 46,
          child: Center(
            child: Badge(
              smallSize: 7,
              child: Icon(
                Icons.notifications_none_rounded,
                size: 24,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
