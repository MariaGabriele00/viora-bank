import 'package:flutter/material.dart';
import 'package:viora_bank/core/design_system/animations/not_found/viora_not_found_animation.dart';
import 'package:viora_bank/core/design_system/colors/app_colors.dart';
import 'package:viora_bank/core/design_system/widgets/viora_button.dart';

final class NotFoundPage extends StatelessWidget {
  const NotFoundPage({
    required this.onBack,
    super.key,
  });

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: <Color>[
              Color(0xFFFFFAFC),
              Color(0xFFFFF3F7),
              Color(0xFFFFEBF2),
            ],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (
              BuildContext context,
              BoxConstraints constraints,
            ) {
              final width = constraints.maxWidth > 420
                  ? 300.0
                  : constraints.maxWidth - 36;

              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 32,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight - 64,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      VioraNotFoundAnimation(
                        width: width,
                        logoAssetPath: 'assets/logo.png',
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        'Ops, essa rota não passou.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.text,
                          fontSize: 27,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.9,
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: 320,
                        ),
                        child: Text(
                          'Não encontramos o caminho que você tentou acessar.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.muted,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            height: 1.5,
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      SizedBox(
                        width: 220,
                        child: VioraButton(
                          label: 'Voltar',
                          onPressed: onBack,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
