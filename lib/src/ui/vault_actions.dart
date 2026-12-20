import 'package:flutter/material.dart';

import '../security/biometric_unlock.dart';
import '../session/vault_session.dart';
import 'app_scope.dart';
import 'widgets/common.dart';

/// Acciones compartidas entre pantallas: huella.

/// Activa la huella con la sesión abierta. Devuelve `true` si se activó.
Future<bool> enableBiometric(BuildContext context) async {
  final scope = AppScope.read(context);
  try {
    final availability = await scope.biometric.availability();
    if (availability != BiometricAvailability.available) {
      if (context.mounted) {
        showMessage(context, biometricUnavailableText(context, availability));
      }
      return false;
    }
    await scope.runExternal(() => scope.biometric.enable(scope.session));
    if (context.mounted) {
      showMessage(context, context.l10n.biometricEnabled);
    }
    return true;
  } on BiometricCanceledException {
    return false;
  } on VaultLockedException {
    return false;
  } catch (e) {
    if (context.mounted) {
      showMessage(
        context,
        e is BiometricFailedException && e.message != null
            ? context.l10n.biometricEnableFailedReason(e.message!)
            : context.l10n.biometricEnableFailed,
      );
    }
    return false;
  }
}

String biometricUnavailableText(
  BuildContext context,
  BiometricAvailability availability,
) => switch (availability) {
  BiometricAvailability.available => '',
  BiometricAvailability.notEnrolled => context.l10n.biometricNotEnrolled,
  BiometricAvailability.unsupported => context.l10n.biometricUnsupported,
  BiometricAvailability.error => context.l10n.biometricCheckError,
};

/// Tras crear o restaurar la bóveda, ofrece activar la huella.
Future<void> offerBiometric(BuildContext context) async {
  final scope = AppScope.read(context);
  if (await scope.biometric.availability() != BiometricAvailability.available ||
      !context.mounted) {
    return;
  }
  final accept = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      icon: const Icon(Icons.fingerprint),
      title: Text(context.l10n.offerBiometricTitle),
      content: Text(context.l10n.offerBiometricBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(context.l10n.notNow),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(context.l10n.turnOn),
        ),
      ],
    ),
  );
  if (accept == true && context.mounted) await enableBiometric(context);
}
