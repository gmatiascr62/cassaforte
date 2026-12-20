import 'dart:async';

import 'package:flutter/material.dart';

import '../../backup/qr_backup_service.dart';
import '../../session/vault_session.dart';
import '../../storage/backup_files.dart';
import '../app_scope.dart';
import '../widgets/common.dart';

/// Exporta la copia de seguridad: aviso, contraseña maestra, PDF.
Future<void> exportPdfBackup(BuildContext context) async {
  final scope = AppScope.read(context);
  final l = context.l10n;
  final proceed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      icon: const Icon(Icons.picture_as_pdf_outlined),
      title: Text(l.exportBackup),
      content: SingleChildScrollView(child: Text(l.exportWarning)),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(l.continueLabel),
        ),
      ],
    ),
  );
  if (proceed != true || !context.mounted) return;
  final password = await showPasswordPrompt(
    context,
    title: l.confirmMasterPassword,
    message: l.backupEncryptedWith,
    confirmLabel: l.createBackup,
  );
  if (password == null || !context.mounted) return;

  unawaited(
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => PopScope(
        canPop: false,
        child: AlertDialog(
          content: Row(
            children: [
              const CircularProgressIndicator(),
              const SizedBox(width: 16),
              Expanded(child: Text(l.generatingBackup)),
            ],
          ),
        ),
      ),
    ),
  );
  void closeProgress() {
    if (context.mounted) Navigator.of(context, rootNavigator: true).pop();
  }

  final PdfBackup backup;
  try {
    final entries = await scope.session.confirmMasterPassword(password);
    backup = await scope.qrBackup.createPdf(
      entries,
      password,
      pageHeader: l.pdfPageHeader,
      fileNamePrefix: l.backupFilePrefix,
    );
  } on WrongPasswordException {
    closeProgress();
    if (context.mounted) showMessage(context, l.wrongPasswordShort);
    return;
  } on VaultLockedException {
    closeProgress();
    return;
  } catch (_) {
    closeProgress();
    if (context.mounted) showMessage(context, l.backupFailed);
    return;
  }
  closeProgress();
  if (!context.mounted) return;
  await Navigator.of(context).push(
    MaterialPageRoute<void>(builder: (_) => ExportResultScreen(backup: backup)),
  );
}

/// Copia lista: guardar, imprimir o compartir.
class ExportResultScreen extends StatelessWidget {
  const ExportResultScreen({super.key, required this.backup});

  final PdfBackup backup;

  Future<void> _save(BuildContext context) async {
    final scope = AppScope.read(context);
    try {
      final saved = await scope.runExternal(
        () => scope.backupFiles.save(
          backup.fileName,
          backup.pdf,
          mimeType: 'application/pdf',
        ),
      );
      if (saved && context.mounted) {
        showMessage(context, context.l10n.pdfSaved);
      }
    } on BackupFileException {
      if (context.mounted) showMessage(context, context.l10n.pdfSaveFailed);
    }
  }

  Future<void> _run(
    BuildContext context,
    Future<void> Function(BackupFiles files) action,
  ) async {
    final scope = AppScope.read(context);
    try {
      await scope.runExternal(() => action(scope.backupFiles));
    } on BackupFileException {
      if (context.mounted) showMessage(context, context.l10n.actionFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.backupTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            CenteredBody(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    size: 56,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    context.l10n.backupReady,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    context.l10n.backupSummary(
                      backup.codes,
                      backup.pages,
                      backup.shortId,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Card(
                    elevation: 0,
                    color: theme.colorScheme.secondaryContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(context.l10n.backupKeepSafe),
                    ),
                  ),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: () => _save(context),
                    icon: const Icon(Icons.save_alt),
                    label: Text(context.l10n.savePdf),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => _run(
                      context,
                      (f) => f.print(backup.fileName, backup.pdf),
                    ),
                    icon: const Icon(Icons.print_outlined),
                    label: Text(context.l10n.print),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => _run(
                      context,
                      (f) => f.share(backup.fileName, backup.pdf),
                    ),
                    icon: const Icon(Icons.share_outlined),
                    label: Text(context.l10n.share),
                  ),
                  const SizedBox(height: 24),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(context.l10n.done),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
