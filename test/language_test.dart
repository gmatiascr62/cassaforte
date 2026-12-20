import 'dart:convert';
import 'dart:io';

import 'package:cassaforte/l10n/app_localizations.dart';
import 'package:cassaforte/src/legal/terms.dart';
import 'package:cassaforte/src/ui/cassaforte_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'backup_flow_test.dart' show Phone, master, tap, typePassword;

/// Rastros de español: acentos, signos de apertura, comillas angulares y
/// palabras que no existen en inglés.
final _spanish = RegExp(
  r'[áéíóúñÁÉÍÓÚÑ¿¡«»]|\b(de|del|la|las|los|el|una|que|con|para|por|tus|'
  r'Guardar|Cancelar|Buscar|Añadir|Contraseña|Copia|Hoja|Nombre|Usuario|'
  r'Tipo|Tarjeta|Sesión|Contacto|Ajustes|Bloquear|Desbloquear|Listo|'
  r'Activar|Eliminar|Editar|Copiar)\b',
);

/// Todos los textos y tooltips visibles en pantalla.
List<String> _visibleTexts(WidgetTester tester) => [
  for (final w in tester.allWidgets)
    if (w is Text)
      w.data ?? w.textSpan?.toPlainText() ?? ''
    else if (w is RichText)
      w.text.toPlainText()
    else if (w is Tooltip)
      w.message ?? '',
];

void _expectNoSpanish(WidgetTester tester, String where) {
  final found = _visibleTexts(tester).where(_spanish.hasMatch).toList();
  expect(found, isEmpty, reason: 'Texto en español en $where: $found');
}

void main() {
  group('Idioma del teléfono', () {
    test('español de cualquier país → español; cualquier otro → inglés', () {
      Locale pick(List<Locale>? l) => CassaforteApp.resolveLocale(l);
      expect(pick(const [Locale('es', 'AR')]), const Locale('es'));
      expect(pick(const [Locale('es', 'ES')]), const Locale('es'));
      expect(pick(const [Locale('es')]), const Locale('es'));
      expect(pick(const [Locale('en', 'US')]), const Locale('en'));
      expect(pick(const [Locale('pt', 'BR')]), const Locale('en'));
      expect(pick(const [Locale('fr', 'FR')]), const Locale('en'));
      expect(pick(const [Locale('it')]), const Locale('en'));
      // Cuenta el idioma principal del teléfono.
      expect(pick(const [Locale('pt'), Locale('es')]), const Locale('en'));
      expect(pick(const []), const Locale('en'));
      expect(pick(null), const Locale('en'));
    });

    Future<void> withDeviceLocales(
      WidgetTester tester,
      List<Locale> locales,
    ) async {
      tester.platformDispatcher.localesTestValue = locales;
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    }

    testWidgets('teléfono en portugués: la app aparece en inglés', (
      tester,
    ) async {
      await withDeviceLocales(tester, const [Locale('pt', 'BR')]);
      final phone = Phone(tester, termsAccepted: false, locale: null);
      await phone.open();
      expect(find.text('Welcome to Keyden'), findsOneWidget);
      _expectNoSpanish(tester, 'la bienvenida');
      await phone.close();
    });

    testWidgets('teléfono en español de Argentina: la app aparece en español', (
      tester,
    ) async {
      await withDeviceLocales(tester, const [Locale('es', 'AR')]);
      final phone = Phone(tester, termsAccepted: false, locale: null);
      await phone.open();
      expect(find.text('Bienvenido a Keyden'), findsOneWidget);
      await phone.close();
    });

    testWidgets('en inglés no aparece ningún texto en español', (tester) async {
      await withDeviceLocales(tester, const [Locale('en', 'US')]);
      final phone = Phone(tester, termsAccepted: false, locale: null);
      await phone.open();

      // Bienvenida y creación de la bóveda.
      _expectNoSpanish(tester, 'la bienvenida');
      await tap(tester, find.text('Read the Terms of Use'));
      expect(find.text('1. What Keyden is'), findsOneWidget);
      _expectNoSpanish(tester, 'los Términos de uso');
      tester.state<NavigatorState>(find.byType(Navigator).first).pop();
      await tester.pumpAndSettle();
      await tap(tester, find.byType(Checkbox));
      await tap(tester, find.text('Create a new vault'));
      _expectNoSpanish(tester, 'el formulario de la bóveda');
      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), master);
      await tester.enterText(fields.at(1), master);
      await tap(tester, find.byType(Checkbox));
      await tap(tester, find.widgetWithText(FilledButton, 'Create vault'));
      expect(find.textContaining('Nothing saved yet'), findsOneWidget);
      _expectNoSpanish(tester, 'la lista vacía');

      // Una tarjeta: formulario, lista y detalle.
      await tap(tester, find.text('Add'));
      expect(find.text('New login'), findsOneWidget);
      _expectNoSpanish(tester, 'el formulario de sesión');
      await tap(tester, find.byKey(const ValueKey('entry-type')));
      await tester.tap(find.text('Card').last);
      await tester.pumpAndSettle();
      expect(find.text('New card'), findsOneWidget);
      _expectNoSpanish(tester, 'el formulario de tarjeta');
      await tap(tester, find.widgetWithText(FilledButton, 'Save'));
      expect(find.text('Enter the card number.'), findsOneWidget);
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Name *'),
        'Visa Bank',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Card number *'),
        '4111 1111 1111 1234',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Expiration'),
        '08/29',
      );
      await tap(tester, find.widgetWithText(FilledButton, 'Save'));
      expect(find.text('•••• 1234 · 08/29'), findsOneWidget);
      expect(find.byTooltip('Unlock for 5 minutes'), findsOneWidget);
      _expectNoSpanish(tester, 'la lista');
      await tap(tester, find.text('Visa Bank'));
      expect(find.text('Card number'), findsOneWidget);
      expect(find.textContaining('Modified: '), findsOneWidget);
      _expectNoSpanish(tester, 'el detalle');
      tester.state<NavigatorState>(find.byType(Navigator).first).pop();
      await tester.pumpAndSettle();

      // Ajustes, seguridad y exportar la copia (antes, se espera a que se
      // vaya el aviso «Saved.», que tapa la parte de abajo).
      await tester.pumpAndSettle(const Duration(seconds: 5));
      await tap(tester, find.byTooltip('Settings and backups'));
      _expectNoSpanish(tester, 'Ajustes');
      await tap(tester, find.text('Security and limitations'));
      _expectNoSpanish(tester, 'Seguridad y limitaciones');
      tester.state<NavigatorState>(find.byType(Navigator).first).pop();
      await tester.pumpAndSettle();
      await tap(tester, find.text('Export backup'));
      _expectNoSpanish(tester, 'el aviso de exportación');
      await tap(tester, find.text('Continue'));
      await typePassword(tester, master);
      await tap(tester, find.text('Create backup'));
      expect(find.text('Backup ready'), findsOneWidget);
      _expectNoSpanish(tester, 'la copia lista');
      await tap(tester, find.text('Save PDF'));
      expect(phone.files.savedName, startsWith('keyden-backup-'));
      expect(find.text('PDF saved.'), findsOneWidget);
      await phone.close();
      await tester.pumpAndSettle();

      // Pantalla de bloqueo.
      expect(find.text('The vault is locked.'), findsOneWidget);
      _expectNoSpanish(tester, 'la pantalla de bloqueo');
    });
  });

  group('Traducciones', () {
    Map<String, Object?> arb(String locale) =>
        jsonDecode(File('lib/l10n/app_$locale.arb').readAsStringSync())
            as Map<String, Object?>;
    Iterable<String> keys(Map<String, Object?> m) =>
        m.keys.where((k) => !k.startsWith('@'));

    test('español e inglés tienen los mismos textos', () {
      expect(keys(arb('en')).toSet(), keys(arb('es')).toSet());
    });

    test('los textos en inglés no tienen rastros de español', () {
      final en = arb('en');
      final bad = [
        for (final k in keys(en))
          if (RegExp(r'[áéíóúñÁÉÍÓÚÑ¿¡«»]').hasMatch(en[k]! as String)) k,
      ];
      expect(bad, isEmpty);
    });

    test('los Términos en inglés están completos y sin español', () {
      expect(termsFor('en'), hasLength(termsFor('es').length));
      for (final section in termsFor('en')) {
        for (final text in [section.title, ...section.paragraphs]) {
          expect(_spanish.hasMatch(text), isFalse, reason: text);
        }
      }
    });

    test('el encabezado del PDF y el nombre del archivo, en cada idioma', () {
      final en = lookupAppLocalizations(const Locale('en'));
      final es = lookupAppLocalizations(const Locale('es'));
      expect(
        en.pdfPageHeader('AB12-CD34', 1, 2),
        'Keyden - Backup AB12-CD34 - Sheet 1 of 2',
      );
      expect(
        es.pdfPageHeader('AB12-CD34', 1, 2),
        'Keyden - Copia AB12-CD34 - Hoja 1 de 2',
      );
      expect(en.backupFilePrefix, 'keyden-backup');
      expect(es.backupFilePrefix, 'keyden-copia');
      expect(en.minutes(1), '1 minute');
      expect(en.minutes(5), '5 minutes');
      expect(es.minutes(1), '1 minuto');
    });
  });
}
