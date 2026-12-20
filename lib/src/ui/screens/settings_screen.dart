import 'package:flutter/material.dart';

import '../../security/biometric_unlock.dart';
import '../../session/unlock_timer_settings.dart';
import '../app_scope.dart';
import '../vault_actions.dart';
import '../widgets/common.dart';
import 'export_screen.dart';
import 'recovery_screen.dart';
import 'security_info_screen.dart';
import 'terms_screen.dart';

/// Ajustes: desbloqueo con huella y copias de seguridad.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  BiometricAvailability? _availability;
  bool _enabled = false;
  bool _working = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_availability == null) _refresh();
  }

  Future<void> _refresh() async {
    final biometric = AppScope.read(context).biometric;
    BiometricAvailability availability;
    try {
      availability = await biometric.availability();
    } catch (_) {
      availability = BiometricAvailability.error;
    }
    final enabled = await biometric.isEnabled();
    if (mounted) {
      setState(() {
        _availability = availability;
        _enabled = enabled;
      });
    }
  }

  Future<void> _toggle(bool value) async {
    setState(() => _working = true);
    if (value) {
      await enableBiometric(context);
    } else {
      await AppScope.read(context).biometric.disable();
      if (mounted) showMessage(context, context.l10n.biometricDisabled);
    }
    await _refresh();
    if (mounted) setState(() => _working = false);
  }

  Future<void> _chooseTimer() async {
    final settings = AppScope.read(context).unlockTimer;
    final chosen = await showDialog<Duration>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text(context.l10n.unlockTimerTitle),
        children: [
          RadioGroup<Duration>(
            groupValue: settings.duration,
            onChanged: (d) => Navigator.of(context).pop(d),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final d in UnlockTimerSettings.options)
                  RadioListTile<Duration>(
                    value: d,
                    title: Text(context.l10n.minutes(d.inMinutes)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
    if (chosen == null || chosen == settings.duration) return;
    try {
      await settings.setDuration(chosen);
    } catch (_) {
      if (mounted) showMessage(context, context.l10n.settingSaveFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final availability = _availability;
    final available = availability == BiometricAvailability.available;
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.settings)),
      body: SafeArea(
        child: ListView(
          children: [
            CenteredBody(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _Header(context.l10n.unlockSection),
                  SwitchListTile(
                    secondary: const Icon(Icons.fingerprint),
                    title: Text(context.l10n.biometricSetting),
                    subtitle: Text(
                      availability == null
                          ? context.l10n.checking
                          : available || _enabled
                          ? context.l10n.biometricSettingInfo
                          : biometricUnavailableText(context, availability),
                    ),
                    isThreeLine: true,
                    value: _enabled,
                    onChanged: _working || (!available && !_enabled)
                        ? null
                        : _toggle,
                  ),
                  ListenableBuilder(
                    listenable: AppScope.of(context).unlockTimer,
                    builder: (context, _) => ListTile(
                      leading: const Icon(Icons.timer_outlined),
                      title: Text(context.l10n.unlockTimerTitle),
                      subtitle: Text(
                        context.l10n.unlockTimerInfo(
                          context.l10n.minutes(
                            AppScope.of(context).unlockTimer.duration.inMinutes,
                          ),
                        ),
                      ),
                      isThreeLine: true,
                      onTap: _chooseTimer,
                    ),
                  ),
                  const Divider(),
                  _Header(context.l10n.backupsSection),
                  ListTile(
                    leading: const Icon(Icons.picture_as_pdf_outlined),
                    title: Text(context.l10n.exportBackup),
                    subtitle: Text(context.l10n.exportBackupInfo),
                    onTap: () => exportPdfBackup(context),
                  ),
                  ListTile(
                    leading: const Icon(Icons.download),
                    title: Text(context.l10n.importBackup),
                    subtitle: Text(context.l10n.importBackupInfo),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) =>
                            const RecoveryScreen(mode: RecoveryMode.import),
                      ),
                    ),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.gavel_outlined),
                    title: Text(context.l10n.termsTitle),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const TermsScreen(),
                      ),
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.info_outline),
                    title: Text(context.l10n.securityInfo),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const SecurityInfoScreen(),
                      ),
                    ),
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

class _Header extends StatelessWidget {
  const _Header(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleSmall
            ?.copyWith(color: Theme.of(context).colorScheme.primary),
      ),
    );
  }
}
