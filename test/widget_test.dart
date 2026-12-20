import 'dart:convert';
import 'dart:typed_data';

import 'package:cassaforte/src/crypto/vault_cipher.dart';
import 'package:cassaforte/src/legal/terms.dart';
import 'package:cassaforte/src/model/vault_entry.dart';
import 'package:cassaforte/src/security/biometric_unlock.dart';
import 'package:cassaforte/src/security/clipboard_guard.dart';
import 'package:cassaforte/src/session/unlock_timer_settings.dart';
import 'package:cassaforte/src/session/vault_session.dart';
import 'package:cassaforte/src/ui/cassaforte_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

Future<TermsAcceptance> acceptedTerms() async {
  final terms = TermsAcceptance(MemoryVaultStore());
  await terms.accept();
  return terms;
}

Future<void> tapVisible(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
}

void main() {
  testWidgets('flujo completo: crear, añadir, ver, bloquear, eliminar', (
    tester,
  ) async {
    final store = MemoryVaultStore();
    final session = VaultSession(
      store: store,
      cipher: VaultCipher(keyDerivation: FakeKdf()),
      newKdfParams: fastKdfParams,
    );
    final clipboard = ClipboardGuard(clipboard: FakeClipboard());
    final terms = TermsAcceptance(MemoryVaultStore());
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpWidget(
      CassaforteApp(
        locale: const Locale('es'),
        session: session,
        clipboard: clipboard,
        biometric: BiometricUnlock(
          store: MemoryVaultStore(),
          platform: FakeBiometricPlatform()
            ..status = BiometricAvailability.unsupported,
        ),
        backupFiles: FakeBackupFiles(),
        terms: terms,
      ),
    );
    await session.initialize();
    await tester.pumpAndSettle();

    // Configuración con aviso de recuperación.
    expect(find.text('Bienvenido a Keyden'), findsOneWidget);
    expect(find.textContaining('no habrá forma de recuperar'), findsOneWidget);

    // Pantalla inicial: crear o recuperar.
    expect(find.text('Crear bóveda nueva'), findsOneWidget);
    expect(find.text('Recuperar mis contraseñas'), findsOneWidget);

    // Sin aceptar los Términos de uso no se puede avanzar.
    await tapVisible(tester, find.text('Crear bóveda nueva'));
    await tester.pumpAndSettle();
    expect(find.text('Primero aceptá los Términos de uso.'), findsOneWidget);
    await tapVisible(tester, find.text('Recuperar mis contraseñas'));
    await tester.pumpAndSettle();
    expect(find.text('Escanear códigos QR'), findsNothing);
    expect(await terms.isAccepted(), isFalse);

    // Se pueden leer desde la misma pantalla.
    await tapVisible(tester, find.text('Leer los Términos de uso'));
    await tester.pumpAndSettle();
    expect(find.text('6. Limitación de responsabilidad'), findsOneWidget);
    tester.state<NavigatorState>(find.byType(Navigator).first).pop();
    await tester.pumpAndSettle();

    await tapVisible(tester, find.byType(Checkbox));
    await tapVisible(tester, find.text('Crear bóveda nueva'));
    await tester.pumpAndSettle();

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'contraseña maestra 1');
    await tester.enterText(fields.at(1), 'contraseña maestra 2');
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Crear bóveda'));
    await tester.pumpAndSettle();
    expect(find.text('Las contraseñas no coinciden.'), findsOneWidget);

    await tester.enterText(fields.at(1), 'contraseña maestra 1');
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Crear bóveda'));
    await tester.pumpAndSettle();
    expect(
      find.text('Debes confirmar que has leído el aviso.'),
      findsOneWidget,
    );
    expect(store.bytes, isNull);

    await tapVisible(tester, find.byType(Checkbox));
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Crear bóveda'));
    await tester.pumpAndSettle();
    expect(session.status, VaultStatus.unlocked);
    expect(await terms.isAccepted(), isTrue);
    expect(find.textContaining('Todavía no guardaste nada'), findsOneWidget);

    // Añadir una cuenta.
    await tapVisible(tester, find.text('Añadir'));
    await tester.pumpAndSettle();
    final form = find.byType(TextFormField);
    await tester.enterText(form.at(0), 'Correo');
    // Formulario: nombre, usuario y contraseña (al final).
    expect(form, findsNWidgets(3));
    await tester.enterText(form.at(1), 'yo@example.com');
    await tester.enterText(form.at(2), 'S3creta!');
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Guardar'));
    await tester.pumpAndSettle();
    expect(find.text('Correo'), findsOneWidget);
    expect(session.entries, hasLength(1));

    // Búsqueda.
    await tester.enterText(find.byType(SearchBar), 'banco');
    await tester.pump();
    expect(find.text('Correo'), findsNothing);
    await tester.enterText(find.byType(SearchBar), 'CORR');
    await tester.pump();
    expect(find.text('Correo'), findsOneWidget);

    // Detalle: contraseña oculta por defecto.
    await tapVisible(tester, find.text('Correo'));
    await tester.pumpAndSettle();
    expect(find.text('S3creta!'), findsNothing);
    await tester.tap(find.byTooltip('Mostrar contraseña'));
    await tester.pump();
    expect(find.text('S3creta!'), findsOneWidget);

    // Pasar a segundo plano bloquea y cierra el detalle.
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    await tester.pumpAndSettle();
    expect(session.status, VaultStatus.locked);
    expect(find.text('La bóveda está bloqueada.'), findsOneWidget);
    expect(find.text('S3creta!'), findsNothing);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();

    // Contraseña incorrecta.
    await tester.enterText(find.byType(TextFormField), 'no es esta');
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Desbloquear'));
    await tester.pumpAndSettle();
    expect(
      find.text('Contraseña incorrecta o archivo alterado.'),
      findsOneWidget,
    );

    await tester.enterText(find.byType(TextFormField), 'contraseña maestra 1');
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Desbloquear'));
    await tester.pumpAndSettle();
    // Se vuelve a la misma pantalla, con la contraseña oculta otra vez.
    expect(find.byTooltip('Mostrar contraseña'), findsOneWidget);
    expect(find.text('S3creta!'), findsNothing);

    // Eliminar pide confirmación.
    await tester.tap(find.byTooltip('Eliminar'));
    await tester.pumpAndSettle();
    expect(find.text('¿Eliminar la sesión?'), findsOneWidget);
    await tapVisible(tester, find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(session.entries, hasLength(1));

    await tester.tap(find.byTooltip('Eliminar'));
    await tester.pumpAndSettle();
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Eliminar'));
    await tester.pumpAndSettle();
    expect(session.entries, isEmpty);
    expect(find.textContaining('Todavía no guardaste nada'), findsOneWidget);

    session.lock();
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('el generador entrega una contraseña al formulario', (
    tester,
  ) async {
    final store = MemoryVaultStore();
    final session = VaultSession(
      store: store,
      cipher: VaultCipher(keyDerivation: FakeKdf()),
      newKdfParams: fastKdfParams,
    );
    await tester.pumpWidget(
      CassaforteApp(
        locale: const Locale('es'),
        session: session,
        clipboard: ClipboardGuard(clipboard: FakeClipboard()),
        biometric: BiometricUnlock(
          store: MemoryVaultStore(),
          platform: FakeBiometricPlatform()
            ..status = BiometricAvailability.unsupported,
        ),
        backupFiles: FakeBackupFiles(),
        terms: await acceptedTerms(),
      ),
    );
    await session.initialize();
    await session.create('contraseña maestra 1');
    await tester.pumpAndSettle();

    await tapVisible(tester, find.text('Añadir'));
    await tester.pumpAndSettle();
    await tapVisible(tester, find.text('Generar contraseña'));
    await tester.pumpAndSettle();
    expect(find.text('Generador de contraseñas'), findsOneWidget);
    await tapVisible(tester, find.text('Usar esta contraseña'));
    await tester.pumpAndSettle();

    final passwordField = tester.widget<EditableText>(
      find.descendant(
        of: find.byType(TextFormField).at(2),
        matching: find.byType(EditableText),
      ),
    );
    expect(passwordField.controller.text, hasLength(20));

    session.lock();
    await tester.pumpAndSettle();
  });

  testWidgets('restaurar un archivo .cassaforte de una versión anterior', (
    tester,
  ) async {
    // Copia hecha en "otro teléfono".
    final source = VaultSession(
      store: MemoryVaultStore(),
      cipher: VaultCipher(keyDerivation: FakeKdf()),
      newKdfParams: fastKdfParams,
    );
    await source.initialize();
    await source.create('contraseña maestra 1');
    await source.saveEntry(VaultEntry.create(title: 'Banco', password: 'x1'));
    final backup = await source.exportBackup('contraseña maestra 1');
    source.dispose();

    final store = MemoryVaultStore();
    final files = FakeBackupFiles()..toOpen = backup;
    final session = VaultSession(
      store: store,
      cipher: VaultCipher(keyDerivation: FakeKdf()),
      newKdfParams: fastKdfParams,
    );
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpWidget(
      CassaforteApp(
        locale: const Locale('es'),
        session: session,
        clipboard: ClipboardGuard(clipboard: FakeClipboard()),
        biometric: BiometricUnlock(
          store: MemoryVaultStore(),
          platform: FakeBiometricPlatform()
            ..status = BiometricAvailability.unsupported,
        ),
        backupFiles: files,
        terms: await acceptedTerms(),
      ),
    );
    await session.initialize();
    await tester.pumpAndSettle();

    // Compatibilidad: archivo .cassaforte de una versión anterior.
    await tapVisible(tester, find.byType(Checkbox));
    await tapVisible(tester, find.text('Recuperar mis contraseñas'));
    await tester.pumpAndSettle();
    await tapVisible(tester, find.text('Seleccionar archivo PDF'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.byType(TextFormField),
      ),
      'contraseña maestra 1',
    );
    await tester.tap(find.text('Abrir'));
    await tester.pumpAndSettle();
    expect(session.status, VaultStatus.unlocked);
    expect(find.text('Restauración completada'), findsOneWidget);
    expect(find.textContaining('Se recuperaron 1 cuenta'), findsOneWidget);
    await tester.tap(find.text('Aceptar'));
    await tester.pumpAndSettle();
    expect(find.text('Banco'), findsOneWidget);

    session.lock();
    await tester.pump(const Duration(seconds: 5));
  });

  Future<VaultSession> openVaultWith(
    WidgetTester tester,
    FakeBiometricPlatform platform, {
    FakeClipboard? clipboard,
    DateTime Function()? now,
    UnlockTimerSettings? unlockTimer,
  }) async {
    final session = VaultSession(
      store: MemoryVaultStore(),
      cipher: VaultCipher(keyDerivation: FakeKdf()),
      newKdfParams: fastKdfParams,
      now: now,
    );
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpWidget(
      CassaforteApp(
        locale: const Locale('es'),
        session: session,
        clipboard: ClipboardGuard(clipboard: clipboard ?? FakeClipboard()),
        biometric: BiometricUnlock(
          store: MemoryVaultStore(),
          platform: platform,
        ),
        backupFiles: FakeBackupFiles(),
        terms: await acceptedTerms(),
        unlockTimer: unlockTimer,
      ),
    );
    await session.initialize();
    await session.create('contraseña maestra 1');
    await tester.pumpAndSettle();
    return session;
  }

  testWidgets('activar la huella desde Ajustes y desbloquear con ella', (
    tester,
  ) async {
    final platform = FakeBiometricPlatform();
    final session = await openVaultWith(tester, platform);

    await tester.tap(find.byTooltip('Ajustes y copias'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Comprobando'), findsNothing);
    final toggle = find.byType(SwitchListTile);
    expect(tester.widget<SwitchListTile>(toggle).onChanged, isNotNull);
    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(tester.widget<SwitchListTile>(toggle).value, isTrue);
    expect(platform.prompts, 1);

    // Al bloquear, la pantalla de desbloqueo muestra la huella sola.
    session.lock();
    await tester.pumpAndSettle();
    expect(session.status, VaultStatus.unlocked);
    expect(platform.prompts, 2);

    // Si se cancela, queda el botón para intentarlo de nuevo.
    platform.cancelNext = true;
    session.lock();
    await tester.pumpAndSettle();
    expect(session.status, VaultStatus.locked);
    await tester.tap(find.text('Usar huella o patrón'));
    await tester.pumpAndSettle();
    expect(session.status, VaultStatus.unlocked);

    // Al terminar, se bloquea sin volver a abrir.
    platform.cancelNext = true;
    session.lock();
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('si el sistema falla al comprobar la huella, no se queda '
      'en «Comprobando»', (tester) async {
    final platform = FakeBiometricPlatform()..failStatus = true;
    final session = await openVaultWith(tester, platform);

    await tester.tap(find.byTooltip('Ajustes y copias'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Comprobando'), findsNothing);
    expect(
      find.text('No se pudo comprobar la huella en este teléfono.'),
      findsOneWidget,
    );
    expect(
      tester.widget<SwitchListTile>(find.byType(SwitchListTile)).onChanged,
      isNull,
    );

    session.lock();
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('lo que se estaba escribiendo se conserva tras bloquear', (
    tester,
  ) async {
    final platform = FakeBiometricPlatform()
      ..status = BiometricAvailability.unsupported;
    final session = await openVaultWith(tester, platform);

    await tester.tap(find.text('Añadir'));
    await tester.pumpAndSettle();
    final form = find.byType(TextFormField);
    await tester.enterText(form.at(0), 'Mi banco');
    await tester.enterText(form.at(2), 'a-medias');

    // Salir a otra aplicación bloquea la bóveda.
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    await tester.pumpAndSettle();
    expect(session.status, VaultStatus.locked);
    expect(find.text('Mi banco'), findsNothing); // oculto bajo el bloqueo
    expect(find.text('Nueva sesión'), findsNothing);

    // «Atrás» con la bóveda bloqueada no descarta el formulario.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'contraseña maestra 1');
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Desbloquear'));
    await tester.pumpAndSettle();

    // Seguimos en el formulario con lo escrito.
    expect(find.text('Nueva sesión'), findsOneWidget);
    expect(find.text('Mi banco'), findsOneWidget);
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'yo@banco.example',
    );
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Guardar'));
    await tester.pumpAndSettle();
    final saved = session.entries.single;
    expect(saved.title, 'Mi banco');
    expect(saved.password, 'a-medias');
    expect(saved.username, 'yo@banco.example');

    session.lock();
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('campos adicionales entre el usuario y la contraseña', (
    tester,
  ) async {
    final platform = FakeBiometricPlatform()
      ..status = BiometricAvailability.unsupported;
    final session = await openVaultWith(tester, platform);

    await tester.tap(find.text('Añadir'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(0), 'Banco');
    await tester.enterText(find.byType(TextFormField).at(1), 'juan');

    // «Añadir campo» está a la derecha, debajo de la contraseña y encima de
    // «Generar contraseña».
    final addY = tester.getCenter(find.text('Añadir campo')).dy;
    final genY = tester.getCenter(find.text('Generar contraseña')).dy;
    expect(addY, lessThan(genY));

    Future<void> addField(String name, {bool hidden = false}) async {
      await tapVisible(tester, find.text('Añadir campo'));
      await tester.pumpAndSettle();
      expect(find.text('Nuevo campo'), findsOneWidget);
      await tester.enterText(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(TextField),
        ),
        name,
      );
      if (hidden) await tester.tap(find.byType(Checkbox));
      await tester.tap(find.widgetWithText(FilledButton, 'Añadir'));
      await tester.pumpAndSettle();
    }

    // Sin nombre no se añade.
    await tapVisible(tester, find.text('Añadir campo'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Añadir'));
    await tester.pump();
    expect(find.text('Escribí un nombre.'), findsOneWidget);
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();

    await addField('Número de cliente');
    await addField('PIN', hidden: true);

    // Los campos nuevos aparecen vacíos, con su nombre, entre el usuario y
    // la contraseña.
    var fields = find.byType(TextFormField);
    expect(fields, findsNWidgets(5));
    String labelOf(int i) => tester
        .widget<TextField>(
          find.descendant(of: fields.at(i), matching: find.byType(TextField)),
        )
        .decoration!
        .labelText!;
    expect(
      [for (var i = 0; i < 5; i++) labelOf(i)],
      ['Nombre *', 'Usuario', 'Número de cliente', 'PIN', 'Contraseña *'],
    );
    await tester.enterText(fields.at(2), '12345');
    await tester.enterText(fields.at(3), '9876');
    await tester.enterText(fields.at(4), 'clave-final');

    // Un campo añadido y quitado (vacío) no se guarda.
    await addField('Sobra');
    expect(find.byType(TextFormField), findsNWidgets(6));
    await tapVisible(tester, find.byTooltip('Quitar Sobra'));
    await tester.pumpAndSettle();
    fields = find.byType(TextFormField);
    expect(fields, findsNWidgets(5));

    await tapVisible(tester, find.widgetWithText(FilledButton, 'Guardar'));
    await tester.pumpAndSettle();
    final saved = session.entries.single;
    expect(saved.username, 'juan');
    expect(saved.password, 'clave-final');
    expect(saved.fields, const [
      CustomField(label: 'Número de cliente', value: '12345'),
      CustomField(label: 'PIN', value: '9876', hidden: true),
    ]);

    // En el detalle: el PIN oculto y la contraseña al final.
    await tester.tap(find.text('Banco'));
    await tester.pumpAndSettle();
    expect(find.text('12345'), findsOneWidget);
    expect(find.text('9876'), findsNothing);
    final labels = tester
        .widgetList<Text>(find.byType(Text))
        .map((t) => t.data)
        .where(
          (t) => const [
            'Nombre',
            'Usuario',
            'Número de cliente',
            'PIN',
            'Contraseña',
          ].contains(t),
        )
        .toList();
    expect(labels, [
      'Nombre',
      'Usuario',
      'Número de cliente',
      'PIN',
      'Contraseña',
    ]);
    await tester.tap(find.byTooltip('Mostrar PIN'));
    await tester.pump();
    expect(find.text('9876'), findsOneWidget);

    // Sigue igual tras bloquear y volver a abrir desde el archivo.
    session.lock();
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'contraseña maestra 1');
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Desbloquear'));
    await tester.pumpAndSettle();
    expect(session.entries.single.fields, hasLength(2));
    expect(find.text('9876'), findsNothing); // se vuelve a ocultar

    session.lock();
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('editar una cuenta antigua conserva su dirección y sus notas', (
    tester,
  ) async {
    final platform = FakeBiometricPlatform()
      ..status = BiometricAvailability.unsupported;
    final session = await openVaultWith(tester, platform);
    final old = VaultEntry.create(
      title: 'Correo',
      url: 'https://correo.example',
      username: 'yo',
      password: 'x',
      notes: 'nota vieja',
    );
    await session.saveEntry(old);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Correo'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Editar'));
    await tester.pumpAndSettle();
    expect(find.text('https://correo.example'), findsOneWidget);
    expect(find.text('nota vieja'), findsOneWidget);
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Guardar'));
    await tester.pumpAndSettle();

    final saved = session.entryById(old.id)!;
    expect(saved.url, isEmpty);
    expect(saved.notes, isEmpty);
    expect(saved.fields, const [
      CustomField(label: 'Dirección web', value: 'https://correo.example'),
      CustomField(label: 'Notas', value: 'nota vieja'),
    ]);

    session.lock();
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('una bóveda existente pide aceptar los términos al abrirla', (
    tester,
  ) async {
    final store = MemoryVaultStore();
    final terms = TermsAcceptance(MemoryVaultStore());
    final previous = VaultSession(
      store: store,
      cipher: VaultCipher(keyDerivation: FakeKdf()),
      newKdfParams: fastKdfParams,
    );
    await previous.initialize();
    await previous.create('contraseña maestra 1');
    previous.dispose();

    final session = VaultSession(
      store: store,
      cipher: VaultCipher(keyDerivation: FakeKdf()),
      newKdfParams: fastKdfParams,
    );
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpWidget(
      CassaforteApp(
        locale: const Locale('es'),
        session: session,
        clipboard: ClipboardGuard(clipboard: FakeClipboard()),
        biometric: BiometricUnlock(
          store: MemoryVaultStore(),
          platform: FakeBiometricPlatform()
            ..status = BiometricAvailability.unsupported,
        ),
        backupFiles: FakeBackupFiles(),
        terms: terms,
      ),
    );
    await session.initialize();
    await tester.pumpAndSettle();

    Future<void> unlock() async {
      await tester.enterText(
        find.byType(TextFormField),
        'contraseña maestra 1',
      );
      await tapVisible(
        tester,
        find.widgetWithText(FilledButton, 'Desbloquear'),
      );
      await tester.pumpAndSettle();
    }

    // Sin aceptar, no se puede usar: vuelve a bloquearse.
    await unlock();
    expect(find.text('Términos de uso'), findsOneWidget);
    await tester.tap(find.text('No acepto'));
    await tester.pumpAndSettle();
    expect(session.status, VaultStatus.locked);
    expect(await terms.isAccepted(), isFalse);

    // Al aceptar, queda registrado y no se vuelve a pedir.
    await unlock();
    await tester.tap(find.text('Acepto'));
    await tester.pumpAndSettle();
    expect(session.status, VaultStatus.unlocked);
    expect(await terms.isAccepted(), isTrue);

    session.lock();
    await tester.pumpAndSettle();
    await unlock();
    expect(find.text('No acepto'), findsNothing);

    // Y se pueden leer desde Ajustes.
    await tester.tap(find.byTooltip('Ajustes y copias'));
    await tester.pumpAndSettle();
    await tapVisible(tester, find.text('Términos de uso'));
    await tester.pumpAndSettle();
    expect(find.text('3. Uso «tal cual» y sin garantías'), findsOneWidget);

    session.lock();
    await tester.pump(const Duration(seconds: 5));
  });

  group('Tipos', () {
    Future<void> chooseType(WidgetTester tester, String label) async {
      await tapVisible(tester, find.byKey(const ValueKey('entry-type')));
      await tester.pumpAndSettle();
      await tester.tap(find.text(label).last);
      await tester.pumpAndSettle();
    }

    Finder field(String label) => find.widgetWithText(TextFormField, label);

    testWidgets('tarjeta: campos propios, número oculto y copiar', (
      tester,
    ) async {
      final clipboard = FakeClipboard();
      final session = await openVaultWith(
        tester,
        FakeBiometricPlatform()..status = BiometricAvailability.unsupported,
        clipboard: clipboard,
      );
      await tester.tap(find.text('Añadir'));
      await tester.pumpAndSettle();
      expect(find.text('Nueva sesión'), findsOneWidget);
      await chooseType(tester, 'Tarjeta');

      expect(find.text('Nueva tarjeta'), findsOneWidget);
      expect(field('Contraseña *'), findsNothing);
      expect(find.text('Generar contraseña'), findsNothing);
      expect(find.text('Añadir campo'), findsOneWidget);
      expect(find.byType(TextFormField), findsNWidgets(5));

      await tester.enterText(field('Nombre *'), 'Visa Banco');
      await tester.enterText(field('Vencimiento'), '13/29');
      await tapVisible(tester, find.widgetWithText(FilledButton, 'Guardar'));
      await tester.pumpAndSettle();
      expect(find.text('Indicá el número de tarjeta.'), findsOneWidget);
      expect(find.textContaining('Escribilo como MM/AA'), findsOneWidget);
      expect(session.entries, isEmpty);

      await tester.enterText(
        field('Número de tarjeta *'),
        '4111 1111 1111 1234',
      );
      await tester.enterText(field('Vencimiento'), '08/29');
      await tester.enterText(field('Nombre del titular'), 'Juan Pérez');
      await tester.enterText(field('Código de seguridad'), '123');
      await tapVisible(tester, find.widgetWithText(FilledButton, 'Guardar'));
      await tester.pumpAndSettle();

      final card = session.entries.single;
      expect(card.type, EntryType.card);
      expect(card.password, isEmpty);
      expect(card.details, {
        'number': '4111 1111 1111 1234',
        'expiry': '08/29',
        'holder': 'Juan Pérez',
        'cvv': '123',
      });

      // Lista: el número oculto y el botón copia el número.
      expect(find.text('•••• 1234 · 08/29'), findsOneWidget);
      await tester.tap(find.byTooltip('Copiar número de tarjeta'));
      await tester.pumpAndSettle();
      expect(clipboard.content, '4111111111111234');
      expect(find.textContaining('en 2 min'), findsOneWidget);

      // Detalle: número y código ocultos hasta mostrarlos.
      await tester.pumpAndSettle(const Duration(seconds: 5));
      await tester.tap(find.text('Visa Banco'));
      await tester.pumpAndSettle();
      expect(find.text('Contraseña'), findsNothing);
      expect(find.text('•••• 1234'), findsOneWidget);
      expect(find.textContaining('4111'), findsNothing);
      expect(find.text('123'), findsNothing);
      await tester.tap(find.byTooltip('Mostrar número de tarjeta'));
      await tester.pump();
      expect(find.text('4111 1111 1111 1234'), findsOneWidget);
      await tester.tap(find.byTooltip('Mostrar código de seguridad'));
      await tester.pump();
      expect(find.text('123'), findsOneWidget);
      await tester.tap(find.byTooltip('Copiar nombre del titular'));
      await tester.pump();
      expect(clipboard.content, 'Juan Pérez');

      session.lock();
      await tester.pump(const Duration(minutes: 3));
    });

    testWidgets('contacto: datos propios, campo extra y copiar entero', (
      tester,
    ) async {
      final clipboard = FakeClipboard();
      final session = await openVaultWith(
        tester,
        FakeBiometricPlatform()..status = BiometricAvailability.unsupported,
        clipboard: clipboard,
      );
      await tester.tap(find.text('Añadir'));
      await tester.pumpAndSettle();
      await chooseType(tester, 'Contacto');
      expect(find.text('Nuevo contacto'), findsOneWidget);
      await tester.enterText(field('Nombre *'), 'Ana');
      await tester.enterText(field('Teléfono'), '+54 11 5555-1234');
      await tester.enterText(field('Email'), 'ana@example.com');

      await tapVisible(tester, find.text('Añadir campo'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(TextField),
        ),
        'Cumpleaños',
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Añadir'));
      await tester.pumpAndSettle();
      await tester.enterText(field('Cumpleaños'), '3 de mayo');
      await tapVisible(tester, find.widgetWithText(FilledButton, 'Guardar'));
      await tester.pumpAndSettle();

      final contact = session.entries.single;
      expect(contact.type, EntryType.contact);
      expect(contact.details, {
        'phone': '+54 11 5555-1234',
        'email': 'ana@example.com',
      });
      expect(contact.fields, const [
        CustomField(label: 'Cumpleaños', value: '3 de mayo'),
      ]);
      expect(find.text('+54 11 5555-1234'), findsOneWidget); // en la lista

      await tester.tap(find.text('Ana'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Copiar teléfono'));
      await tester.pump();
      expect(clipboard.content, '+54 11 5555-1234');

      await tapVisible(tester, find.text('Copiar contacto entero'));
      await tester.pumpAndSettle();
      expect(
        clipboard.content,
        'Ana\n'
        'Teléfono: +54 11 5555-1234\n'
        'Email: ana@example.com\n'
        'Cumpleaños: 3 de mayo',
      );
      expect(find.textContaining('Contacto copiado'), findsOneWidget);

      session.lock();
      await tester.pump(const Duration(minutes: 3));
    });

    testWidgets('cambiar el tipo al editar no pierde ningún dato', (
      tester,
    ) async {
      final session = await openVaultWith(
        tester,
        FakeBiometricPlatform()..status = BiometricAvailability.unsupported,
      );
      final old = VaultEntry.create(
        title: 'Correo',
        username: 'yo',
        password: 'S3creta!',
      );
      await session.saveEntry(old);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Correo'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Editar'));
      await tester.pumpAndSettle();
      expect(find.text('Editar sesión'), findsOneWidget);

      // A contacto: usuario y contraseña pasan a campos adicionales.
      await chooseType(tester, 'Contacto');
      expect(
        find.textContaining('pasaron a campos adicionales'),
        findsOneWidget,
      );
      expect(field('Usuario'), findsOneWidget);
      expect(field('Contraseña'), findsOneWidget);
      expect(field('Teléfono'), findsOneWidget);

      // De vuelta a sesión: vuelven a su lugar.
      await chooseType(tester, 'Sesión');
      expect(find.byTooltip('Quitar Usuario'), findsNothing);
      expect(find.byTooltip('Quitar Contraseña'), findsNothing);
      expect(field('Contraseña *'), findsOneWidget);

      await chooseType(tester, 'Contacto');
      await tester.enterText(field('Teléfono'), '555');
      // Se espera a que se vaya el aviso, que tapa el botón.
      await tester.pumpAndSettle(const Duration(seconds: 5));
      await tapVisible(tester, find.widgetWithText(FilledButton, 'Guardar'));
      await tester.pumpAndSettle();

      final saved = session.entryById(old.id)!;
      expect(saved.type, EntryType.contact);
      expect(saved.username, isEmpty);
      expect(saved.password, isEmpty);
      expect(saved.details, {'phone': '555'});
      expect(saved.fields, const [
        CustomField(label: 'Usuario', value: 'yo'),
        CustomField(label: 'Contraseña', value: 'S3creta!', hidden: true),
      ]);

      session.lock();
      await tester.pump(const Duration(seconds: 5));
    });
  });

  group('Cronómetro de desbloqueo', () {
    void leave(WidgetTester tester) {
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    }

    void comeBack(WidgetTester tester) {
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    }

    /// Reloj de prueba: avanza junto con los temporizadores de la prueba.
    late DateTime clock;
    Future<void> advance(WidgetTester tester, Duration d) async {
      clock = clock.add(d);
      await tester.pump(d);
    }

    setUp(() => clock = DateTime.utc(2026, 12, 13, 12));

    Future<VaultSession> open(
      WidgetTester tester, {
      UnlockTimerSettings? settings,
    }) => openVaultWith(
      tester,
      FakeBiometricPlatform()..status = BiometricAvailability.unsupported,
      now: () => clock,
      unlockTimer: settings,
    );

    testWidgets('se puede salir y volver sin desbloquear hasta que termina', (
      tester,
    ) async {
      final session = await open(tester);
      // Está a la izquierda del generador de contraseñas.
      final timerX = tester
          .getCenter(find.byTooltip('Desbloquear por 5 minutos'))
          .dx;
      final generatorX = tester
          .getCenter(find.byTooltip('Generador de contraseñas'))
          .dx;
      expect(timerX, lessThan(generatorX));

      await tester.tap(find.byTooltip('Desbloquear por 5 minutos'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Desbloqueada por 5 minutos'), findsOneWidget);
      expect(find.text('5:00'), findsOneWidget);

      // Salir y volver no bloquea.
      leave(tester);
      await tester.pump();
      comeBack(tester);
      await tester.pump();
      expect(session.status, VaultStatus.unlocked);

      // Tampoco se bloquea por inactividad (2 minutos) mientras corre.
      await advance(tester, const Duration(minutes: 2));
      expect(session.status, VaultStatus.unlocked);
      expect(find.text('3:00'), findsOneWidget);

      // Termina mientras está fuera de la app: vuelve el bloqueo.
      leave(tester);
      await tester.pump();
      expect(session.status, VaultStatus.unlocked);
      await advance(tester, const Duration(minutes: 3));
      expect(session.status, VaultStatus.locked);
      comeBack(tester);
      await tester.pumpAndSettle();
      expect(find.text('La bóveda está bloqueada.'), findsOneWidget);
    });

    testWidgets('si termina mientras se usa, se bloquea al salir', (
      tester,
    ) async {
      final session = await open(tester);
      await tester.tap(find.byTooltip('Desbloquear por 5 minutos'));
      await tester.pumpAndSettle();
      for (var i = 0; i < 5; i++) {
        await advance(tester, const Duration(minutes: 1));
        session.registerActivity();
      }
      await tester.pump();
      expect(session.status, VaultStatus.unlocked);
      expect(find.byTooltip('Desbloquear por 5 minutos'), findsOneWidget);

      leave(tester);
      await tester.pump();
      expect(session.status, VaultStatus.locked);
      comeBack(tester);
      await tester.pumpAndSettle();
    });

    testWidgets('tocarlo de nuevo vuelve al bloqueo normal', (tester) async {
      final session = await open(tester);
      await tester.tap(find.byTooltip('Desbloquear por 5 minutos'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('keep-unlocked-active')));
      await tester.pumpAndSettle();
      expect(find.text('Volvió el bloqueo normal.'), findsOneWidget);
      leave(tester);
      await tester.pump();
      expect(session.status, VaultStatus.locked);
      comeBack(tester);
      await tester.pumpAndSettle();
    });

    testWidgets('si Android congeló la app y se venció, al volver se bloquea', (
      tester,
    ) async {
      final session = await open(tester);
      await tester.tap(find.byTooltip('Desbloquear por 5 minutos'));
      await tester.pumpAndSettle();
      leave(tester);
      await tester.pump();
      // El reloj avanza pero el temporizador de la app no llega a correr.
      clock = clock.add(const Duration(minutes: 6));
      comeBack(tester);
      await tester.pump();
      expect(session.status, VaultStatus.locked);
      await tester.pumpAndSettle();
    });

    testWidgets('la duración se elige en Ajustes y se guarda', (tester) async {
      final store = MemoryVaultStore();
      final settings = UnlockTimerSettings(store);
      final session = await open(tester, settings: settings);
      await tester.tap(find.byTooltip('Ajustes y copias'));
      await tester.pumpAndSettle();
      expect(find.text('Cronómetro de desbloqueo'), findsOneWidget);
      expect(find.textContaining('5 minutos.'), findsOneWidget);
      await tester.tap(find.text('Cronómetro de desbloqueo'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('15 minutos'));
      await tester.pumpAndSettle();
      expect(find.textContaining('15 minutos.'), findsOneWidget);

      // Se recuerda al volver a abrir la app.
      final reloaded = UnlockTimerSettings(store);
      await reloaded.load();
      expect(reloaded.duration, const Duration(minutes: 15));

      tester.state<NavigatorState>(find.byType(Navigator).first).pop();
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Desbloquear por 15 minutos'));
      await tester.pumpAndSettle();
      expect(find.text('15:00'), findsOneWidget);
      session.lock();
      await tester.pumpAndSettle();
    });
  });

  test('un ajuste del cronómetro dañado o desconocido usa 5 minutos', () async {
    for (final content in ['{', '{"minutes": 7}', '[]']) {
      final store = MemoryVaultStore();
      await store.writeAtomic(Uint8List.fromList(utf8.encode(content)));
      final settings = UnlockTimerSettings(store);
      await settings.load();
      expect(settings.duration, const Duration(minutes: 5));
    }
  });
}
