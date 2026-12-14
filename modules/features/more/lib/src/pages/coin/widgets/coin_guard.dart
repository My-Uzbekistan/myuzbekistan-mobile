import 'package:component_res/component_res.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:more/src/core/extension.dart';
import 'package:shared/shared.dart' hide Toast;

class CoinGuard extends StatelessWidget {
  final Widget child;

  const CoinGuard({super.key, required this.child});

  static void showError(BuildContext context, String message) {
    Toast.showToast(
      message.isEmpty ? context.localization.coinGenericError : message,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CoinCubit, CoinState>(
      listenWhen: (previous, current) => previous.enabled && !current.enabled,
      listener: (context, state) {
        if (context.canPop()) context.pop();
      },
      child: child,
    );
  }
}
