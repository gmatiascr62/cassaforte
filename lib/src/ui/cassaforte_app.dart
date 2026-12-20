import 'dart:async';

import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../backup/qr_backup_service.dart';
import '../legal/terms.dart';
import '../security/biometric_unlock.dart';
import '../security/clipboard_guard.dart';
import '../security/password_generator.dart';
import '../session/unlock_timer_settings.dart';
import '../session/vault_session.dart';
import '../storage/backup_files.dart';
import 'app_scope.dart';
import 'external_ui_guard.dart';
import 'qr_scanner.dart';
import 'screens/setup_screen.dart';
import 'screens/unlock_screen.dart';
import 'screens/vault_screen.dart';

class CassaforteApp extends StatefulWidget {
  const CassaforteApp({
    super.key,
    required this.session,
    required this.clipboard,
    required this.biometric,
    required this.terms,
    this.backupFiles = const MethodChannelBackupFiles(),
    QrBackupService? qrBackup,
    QrScannerFactory? qrScanner,
    PasswordGenerator? generator,
    UnlockTimerSettings? unlockTimer,
    this.locale,
  }) : _generator = generator,
       _qrBackup = qrBackup,
       _qrScanner = qrScanner,
       _unlockTimer = unlockTimer;

  final VaultSession session;
  final ClipboardGuard clipboard;
  final BiometricUnlock biometric;
  final TermsAcceptance terms;
  final BackupFiles backupFiles;
  final PasswordGenerator? _generator;
  final QrBackupService? _qrBackup;
  final QrScannerFactory? _qrScanner;
  final UnlockTimerSettings? _unlockTimer;

  /// Idioma fijo (solo en pruebas). Sin él se usa el del teléfono: español
  /// si está en español; inglés en cualquier otro caso.
  final Locale? locale;

  /// Español si el primer idioma del teléfono es español (de cualquier
  /// país); inglés para todos los demás.
  static Locale resolveLocale(List<Locale>? deviceLocales) =>
      deviceLocales != null &&
          deviceLocales.isNotEmpty &&
          deviceLocales.first.languageCode == 'es'
      ? const Locale('es')
      : const Locale('en');

  @override
  State<CassaforteApp> createState() => _CassaforteAppState();
}

class _CassaforteAppState extends State<CassaforteApp> {
  final _navigatorKey = GlobalKey<NavigatorState>();
  late final PasswordGenerator _generator =
      widget._generator ?? PasswordGenerator();
  late final AppLifecycleListener _lifecycle;
  final _externalUi = ExternalUiGuard();
  final _pending = PendingPrompts();
  late final QrBackupService _qrBackup = widget._qrBackup ?? QrBackupService();
  late final UnlockTimerSettings _unlockTimer =
      widget._unlockTimer ?? UnlockTimerSettings();
  late VaultStatus _lastStatus = widget.session.status;
  bool _keepWasActive = false;

  @override
  void initState() {
    super.initState();
    widget.session.addListener(_onSessionChanged);
    _lifecycle = AppLifecycleListener(
      // Bloquea en cuanto la aplicación deja de estar visible.
      onHide: _lockIfLeft,
      onPause: _lockIfLeft,
      onResume: _onResume,
    );
  }

  void _lockIfLeft() {
    // Durante el diálogo de huella o el selector de archivos, ver
    // [ExternalUiGuard]. Con el cronómetro activo tampoco se bloquea.
    if (!_externalUi.active) widget.session.lockOnLeave();
  }

  void _onResume() {
    unawaited(widget.clipboard.onAppResumed());
    // El cronómetro venció mientras estaba fuera (Android pudo congelar la
    // aplicación y su temporizador no llegó a correr): se bloquea.
    if (widget.session.expireKeepUnlockedIfDue()) widget.session.lock();
  }

  void _onSessionChanged() {
    final status = widget.session.status;
    // Terminó el cronómetro: si la aplicación está fuera de la vista, vuelve
    // el bloqueo normal en el acto. Si se está usando, se bloqueará al salir.
    final keep = widget.session.keepUnlockedUntil != null;
    if (_keepWasActive && !keep && status == VaultStatus.unlocked) {
      final state = WidgetsBinding.instance.lifecycleState;
      if (state != AppLifecycleState.resumed && !_externalUi.active) {
        _keepWasActive = false;
        widget.session.lock();
        return;
      }
    }
    _keepWasActive = keep;
    if (_lastStatus == VaultStatus.needsSetup &&
        status != VaultStatus.needsSetup) {
      // Bóveda creada o recuperada: se cierran las pantallas de recuperación.
      _navigatorKey.currentState?.popUntil((route) => route.isFirst);
    }
    if (_lastStatus == VaultStatus.unlocked && status != VaultStatus.unlocked) {
      // Las pantallas abiertas (p. ej., un formulario a medio completar) se
      // conservan debajo de la pantalla de bloqueo, ocultas y sin foco, para
      // seguir donde se estaba al desbloquear.
      FocusManager.instance.primaryFocus?.unfocus();
    }
    _lastStatus = status;
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    widget.session.removeListener(_onSessionChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme(Brightness brightness) => ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF1F6F5C),
        brightness: brightness,
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
      ),
    );

    return AppScope(
      session: widget.session,
      clipboard: widget.clipboard,
      generator: _generator,
      biometric: widget.biometric,
      backupFiles: widget.backupFiles,
      externalUi: _externalUi,
      pending: _pending,
      terms: widget.terms,
      qrBackup: _qrBackup,
      qrScanner: widget._qrScanner ?? CameraQrScanner.new,
      unlockTimer: _unlockTimer,
      child: MaterialApp(
        navigatorKey: _navigatorKey,
        title: 'Keyden',
        debugShowCheckedModeBanner: false,
        theme: theme(Brightness.light),
        darkTheme: theme(Brightness.dark),
        locale: widget.locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localeListResolutionCallback: (locales, _) =>
            CassaforteApp.resolveLocale(locales),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        builder: (context, child) => Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: (_) => widget.session.registerActivity(),
          child: _LockLayer(child: child!),
        ),
        home: const _Home(),
      ),
    );
  }
}

class _Home extends StatelessWidget {
  const _Home();

  @override
  Widget build(BuildContext context) {
    final status = AppScope.of(context).session.status;
    return switch (status) {
      VaultStatus.initializing => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      VaultStatus.needsSetup => const SetupScreen(),
      // Bloqueada: la lista queda debajo de la pantalla de bloqueo.
      VaultStatus.locked || VaultStatus.unlocked => const VaultScreen(),
    };
  }
}

/// Con la bóveda bloqueada, oculta toda la navegación (sin pintarla, sin
/// foco, sin semántica y sin animaciones) y muestra la pantalla de
/// desbloqueo encima. Así no se pierde lo que se estaba escribiendo.
class _LockLayer extends StatelessWidget {
  const _LockLayer({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final locked = AppScope.of(context).session.status == VaultStatus.locked;
    return Stack(
      fit: StackFit.expand,
      children: [
        ExcludeFocus(
          excluding: locked,
          child: ExcludeSemantics(
            excluding: locked,
            child: TickerMode(
              enabled: !locked,
              child: Offstage(offstage: locked, child: child),
            ),
          ),
        ),
        if (locked)
          // Overlay propio: los campos de texto lo necesitan y la pantalla
          // de bloqueo está fuera del Navigator.
          Overlay(
            initialEntries: [
              OverlayEntry(builder: (_) => const UnlockScreen()),
            ],
          ),
      ],
    );
  }
}
