import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../backup/qr_backup_cipher.dart';
import '../../model/vault_entry.dart';
import '../app_scope.dart';
import '../qr_scanner.dart';

/// Limita el ancho del contenido en pantallas grandes o en horizontal.
class CenteredBody extends StatelessWidget {
  const CenteredBody({super.key, required this.child, this.maxWidth = 640});

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}

/// Campo de texto que no envía sugerencias ni aprendizaje al teclado y
/// cuenta como actividad para el bloqueo por inactividad.
class SecureTextField extends StatelessWidget {
  const SecureTextField({
    super.key,
    required this.controller,
    required this.label,
    this.obscure = false,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.onSubmitted,
    this.suffix,
    this.maxLines = 1,
    this.autofocus = false,
    this.helperText,
    this.enabled = true,
    this.monospace = false,
  });

  final TextEditingController controller;
  final String label;
  final bool obscure;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;
  final Widget? suffix;
  final int maxLines;
  final bool autofocus;
  final String? helperText;
  final bool enabled;
  final bool monospace;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      enabled: enabled,
      autofocus: autofocus,
      autocorrect: false,
      enableSuggestions: false,
      enableIMEPersonalizedLearning: false,
      // Un campo oculto usa el teclado de contraseñas, salvo que se pida
      // otro (p. ej., numérico para el número de una tarjeta).
      keyboardType: obscure
          ? (keyboardType ?? TextInputType.visiblePassword)
          : (maxLines > 1 ? TextInputType.multiline : keyboardType),
      textInputAction: textInputAction,
      maxLines: obscure ? 1 : maxLines,
      minLines: 1,
      validator: validator,
      onFieldSubmitted: onSubmitted,
      onChanged: (_) => AppScope.read(context).session.registerActivity(),
      style: monospace ? const TextStyle(fontFamily: 'monospace') : null,
      decoration: InputDecoration(
        labelText: label,
        helperText: helperText,
        helperMaxLines: 3,
        border: const OutlineInputBorder(),
        suffixIcon: suffix,
      ),
    );
  }
}

/// Botón para mostrar u ocultar una contraseña.
class VisibilityToggle extends StatelessWidget {
  const VisibilityToggle({
    super.key,
    required this.visible,
    required this.onChanged,
  });

  final bool visible;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: visible ? context.l10n.hidePassword : context.l10n.showPassword,
      icon: Icon(visible ? Icons.visibility_off : Icons.visibility),
      onPressed: () => onChanged(!visible),
    );
  }
}

/// Aviso destacado sobre la imposibilidad de recuperar la bóveda.
class RecoveryWarning extends StatelessWidget {
  const RecoveryWarning({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      color: scheme.errorContainer,
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.warning_amber_rounded, color: scheme.onErrorContainer),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                context.l10n.recoveryWarning,
                style: TextStyle(color: scheme.onErrorContainer),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void showMessage(BuildContext context, String message) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  messenger
    ?..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

/// Copia un dato sensible y avisa de que se borrará.
Future<void> copySecret(
  BuildContext context,
  String value, {
  String? what,
}) async {
  final scope = AppScope.read(context);
  scope.session.registerActivity();
  await scope.clipboard.copySecret(value);
  if (!context.mounted) return;
  final after = scope.clipboard.clearAfter;
  final when = after.inSeconds % 60 == 0
      ? '${after.inMinutes} min'
      : '${after.inSeconds} s';
  showMessage(
    context,
    context.l10n.copiedWillClear(what ?? context.l10n.passwordCopied, when),
  );
}

/// Pide una contraseña en un diálogo. Devuelve `null` si se cancela.
Future<String?> showPasswordPrompt(
  BuildContext context, {
  required String title,
  required String message,
  String? confirmLabel,
}) {
  return showDialog<String>(
    context: context,
    builder: (_) => _PasswordPromptDialog(
      title: title,
      message: message,
      confirmLabel: confirmLabel ?? context.l10n.ok,
    ),
  );
}

class _PasswordPromptDialog extends StatefulWidget {
  const _PasswordPromptDialog({
    required this.title,
    required this.message,
    required this.confirmLabel,
  });

  final String title;
  final String message;
  final String confirmLabel;

  @override
  State<_PasswordPromptDialog> createState() => _PasswordPromptDialogState();
}

class _PasswordPromptDialogState extends State<_PasswordPromptDialog> {
  final _controller = TextEditingController();
  bool _visible = false;

  @override
  void dispose() {
    _controller.clear();
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    if (_controller.text.isEmpty) return;
    Navigator.of(context).pop(_controller.text);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(widget.message),
            const SizedBox(height: 16),
            SecureTextField(
              controller: _controller,
              label: context.l10n.masterPassword,
              obscure: !_visible,
              autofocus: true,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(),
              suffix: VisibilityToggle(
                visible: _visible,
                onChanged: (v) => setState(() => _visible = v),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.l10n.cancel),
        ),
        FilledButton(onPressed: _submit, child: Text(widget.confirmLabel)),
      ],
    );
  }
}

/// Ícono de cada tipo de elemento.
IconData entryTypeIcon(EntryType type) => switch (type) {
  EntryType.login => Icons.key_outlined,
  EntryType.card => Icons.credit_card,
  EntryType.contact => Icons.person_outline,
};

/// Número de tarjeta en grupos de 4 cifras, para leerlo mejor.
String groupCardNumber(String number) {
  final digits = number.replaceAll(RegExp(r'[ -]'), '');
  return [
    for (var i = 0; i < digits.length; i += 4)
      digits.substring(i, i + 4 > digits.length ? digits.length : i + 4),
  ].join(' ');
}

/// Número de tarjeta oculto salvo las últimas 4 cifras («•••• 1234»).
String maskCardNumber(String number) {
  final digits = number.replaceAll(RegExp(r'[ -]'), '');
  return digits.length <= 4
      ? '••••'
      : '•••• ${digits.substring(digits.length - 4)}';
}

/// Textos de la app en el idioma elegido: `context.l10n.algo`.
extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// Nombre de cada tipo en el idioma de la app.
String typeLabel(BuildContext context, EntryType type) => switch (type) {
  EntryType.login => context.l10n.typeLogin,
  EntryType.card => context.l10n.typeCard,
  EntryType.contact => context.l10n.typeContact,
};

/// Nombre de un dato propio de un tipo, en el idioma de la app.
String detailLabel(BuildContext context, DetailSpec spec) {
  final l = context.l10n;
  return switch (spec.key) {
    'number' => l.fieldCardNumber,
    'expiry' => l.fieldExpiry,
    'holder' => l.fieldHolder,
    'cvv' => l.fieldCvv,
    'phone' => l.fieldPhone,
    'email' => l.fieldEmail,
    'address' => l.fieldAddress,
    _ => spec.label,
  };
}

/// Ayuda debajo de un dato propio (p. ej., «MM/AA»), o `null`.
String? detailHint(BuildContext context, DetailSpec spec) => switch (spec.key) {
  'expiry' => context.l10n.fieldExpiryHint,
  'cvv' => context.l10n.fieldCvvHint,
  _ => null,
};

/// El contacto entero como texto, con los nombres de los datos en el idioma
/// de la app.
String contactText(BuildContext context, VaultEntry entry) =>
    entry.contactText((spec) => detailLabel(context, spec));

/// Por qué no se pudo usar la cámara, en el idioma de la app.
String scannerErrorText(BuildContext context, QrScannerError error) {
  final l = context.l10n;
  return switch (error) {
    QrScannerError.noAccess => l.cameraNoAccess,
    QrScannerError.noCamera => l.cameraNone,
    QrScannerError.permissionDenied => l.cameraPermissionDenied,
    QrScannerError.openFailed => l.cameraOpenFailed,
  };
}

/// Por qué no se pudo leer una copia, en el idioma de la app.
String backupErrorText(BuildContext context, BackupFormatException e) {
  final l = context.l10n;
  return switch (e.error) {
    BackupError.tooLarge => l.errTooLarge,
    BackupError.invalidContent => l.errInvalidContent,
    BackupError.invalidSize => l.errInvalidSize,
    BackupError.notKeyden => l.errNotKeyden,
    BackupError.unsupportedVersion => l.errUnsupportedVersion,
    BackupError.invalidParams => l.errInvalidParams,
    BackupError.badCompression => l.errBadCompression,
    BackupError.decompressedTooLarge => l.errDecompressedTooLarge,
    BackupError.notPdf => l.errNotPdf,
    BackupError.pdfUnreadable => l.errPdfUnreadable,
    BackupError.pdfNoPages => l.errPdfNoPages,
    BackupError.pdfNoCodes => l.errPdfNoCodes,
    BackupError.pdfForeignCodes => l.errPdfForeignCodes,
    BackupError.missingCodes => l.errMissingCodes(
      '${e.missing.take(10).join(', ')}${e.missing.length > 10 ? '…' : ''}',
    ),
    BackupError.damagedCodes => l.errDamagedCodes,
  };
}
