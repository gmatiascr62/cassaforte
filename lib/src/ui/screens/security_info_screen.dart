import 'package:flutter/material.dart';

import '../../crypto/kdf.dart';
import '../../session/vault_session.dart';
import '../widgets/common.dart';

/// Explica cómo se protege la bóveda y qué limitaciones tiene.
class SecurityInfoScreen extends StatelessWidget {
  const SecurityInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const memoryMiB = KdfParams.defaultMemoryKiB ~/ 1024;
    final autoLock = VaultSession.defaultAutoLock.inMinutes;
    final theme = Theme.of(context);
    final l = context.l10n;
    Widget section(String title, List<String> items) => Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.titleMedium),
          const SizedBox(height: 6),
          for (final item in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('•  '),
                  Expanded(child: Text(item)),
                ],
              ),
            ),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(title: Text(l.securityInfo)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            CenteredBody(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const RecoveryWarning(),
                  const SizedBox(height: 16),
                  section(l.howProtected, [
                    l.secEncryption,
                    l.secKdf(
                      memoryMiB,
                      KdfParams.defaultIterations,
                      KdfParams.defaultParallelism,
                    ),
                    l.secNoStore,
                    l.secLocal,
                    l.secAutoLock(autoLock),
                    l.secScreenshots,
                    l.secBiometricKey,
                    l.secPdf,
                    l.secCamera,
                  ]),
                  section(l.limitations, [
                    l.limNoRecovery,
                    l.limUninstall,
                    l.limMemory,
                    l.limClipboard,
                    l.limWeakPassword,
                    l.limBackupPassword,
                    l.limBackupStale,
                    l.limBiometricPin,
                    l.limTimer,
                    l.limKeyRevoked,
                    l.limDrafts,
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
