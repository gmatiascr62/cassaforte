import 'dart:convert';
import 'dart:typed_data';

import '../storage/vault_store.dart';

/// Versión de los términos. Si cambia el texto de forma relevante, se sube
/// el número y la aplicación vuelve a pedir la aceptación.
const int termsVersion = 2;
const String termsDate = '20 de diciembre de 2026';

class TermsSection {
  const TermsSection(this.title, this.paragraphs);
  final String title;
  final List<String> paragraphs;
}

/// Términos de uso de Keyden.
const List<TermsSection> termsOfUse = [
  TermsSection('1. Qué es Keyden', [
    'Keyden es una aplicación gratuita para guardar contraseñas y otros '
        'datos de acceso de forma cifrada, únicamente en el teléfono del '
        'usuario. No usa cuentas, servidores, sincronización, publicidad ni '
        'analítica, y no tiene permiso de acceso a Internet.',
  ]),
  TermsSection('2. Aceptación', [
    'Al crear una bóveda o restaurar una copia de seguridad, el usuario '
        'declara haber leído y aceptado estos términos. Si no los acepta, '
        'no debe usar la aplicación.',
  ]),
  TermsSection('3. Uso «tal cual» y sin garantías', [
    'La aplicación se ofrece gratuitamente, «tal cual» y «según '
        'disponibilidad», sin garantías de ningún tipo, expresas o '
        'implícitas, incluidas las de funcionamiento ininterrumpido, ausencia '
        'de errores, idoneidad para un fin determinado o seguridad absoluta.',
    'Ningún sistema informático es completamente seguro. Keyden usa '
        'cifrado estándar (AES-256-GCM y Argon2id), pero no puede garantizar '
        'que los datos no sean obtenidos por terceros en todas las '
        'circunstancias.',
  ]),
  TermsSection('4. Responsabilidades del usuario', [
    'El usuario es el único responsable de:',
    '• La seguridad de su teléfono: bloqueo de pantalla, actualizaciones del '
        'sistema, no instalar aplicaciones maliciosas y no usar la aplicación '
        'en un teléfono con acceso root o modificado.',
    '• Elegir una contraseña maestra segura, recordarla y no compartirla. '
        'La contraseña maestra no se guarda en ningún lugar y no puede '
        'recuperarse.',
    '• Hacer y conservar copias de seguridad. Si se pierde, se restablece o '
        'se cambia el teléfono, o se desinstala la aplicación sin una copia, '
        'los datos se pierden definitivamente.',
    '• Las personas a quienes permita usar su teléfono, su huella o su '
        'bloqueo de pantalla.',
    '• El uso que haga de los datos que guarda y de los que copia al '
        'portapapeles.',
  ]),
  TermsSection('5. Limitaciones conocidas', [
    'Mientras la bóveda está abierta, los datos descifrados están en la '
        'memoria del teléfono. Un teléfono con software malicioso, con acceso '
        'root o en manos de otra persona mientras está desbloqueado puede '
        'exponer esos datos. Lo copiado al portapapeles puede ser leído por '
        'otras aplicaciones o por el teclado. Estas y otras limitaciones se '
        'detallan en «Seguridad y limitaciones», dentro de la aplicación.',
  ]),
  TermsSection('6. Limitación de responsabilidad', [
    'En la máxima medida permitida por la ley aplicable, el desarrollador '
        'de Keyden no será responsable por:',
    '• La pérdida, alteración o imposibilidad de acceder a los datos '
        'guardados, incluido el olvido de la contraseña maestra.',
    '• El acceso no autorizado a los datos como consecuencia de la '
        'vulneración, el robo, la pérdida o el uso indebido del teléfono del '
        'usuario, de su sistema operativo, de otras aplicaciones o de sus '
        'copias de seguridad.',
    '• Los daños directos, indirectos, incidentales, especiales o '
        'consecuentes, incluidos los perjuicios económicos, derivados del '
        'uso o de la imposibilidad de usar la aplicación.',
    'Nada de lo dispuesto en estos términos excluye ni limita la '
        'responsabilidad que, según la ley aplicable, no pueda excluirse o '
        'limitarse, ni los derechos que la ley reconozca al usuario de forma '
        'irrenunciable.',
  ]),
  TermsSection('7. Privacidad', [
    'Keyden no recoge, no almacena fuera del teléfono y no envía ningún '
        'dato personal ni de uso. El desarrollador no tiene acceso a la '
        'bóveda, a la contraseña maestra ni a las copias de seguridad del '
        'usuario.',
  ]),
  TermsSection('8. Copias exportadas y contacto', [
    'Las copias PDF con códigos QR contienen datos cifrados. Quien tenga '
        'el archivo y la contraseña correspondiente podría recuperar su '
        'contenido. Al guardar, imprimir o compartir las copias mediante '
        'otros servicios, el usuario debe protegerlas.',
    'Política de privacidad: https://github.com/gmatiascr62/cassaforte/blob/main/docs/PRIVACY.md. '
        'Contacto: gmatiascr62@gmail.com.',
  ]),
  TermsSection('9. Cambios y fin del servicio', [
    'La aplicación puede modificarse, dejar de actualizarse o dejar de '
        'distribuirse en cualquier momento. Estos términos pueden '
        'actualizarse; cuando cambien, la aplicación pedirá aceptarlos de '
        'nuevo para seguir usándola.',
  ]),
];

/// Fecha de la versión vigente, en inglés.
const String termsDateEn = 'December 20, 2026';

/// Términos de uso en inglés: traducción fiel de [termsOfUse] (misma
/// versión).
const List<TermsSection> termsOfUseEn = [
  TermsSection('1. What Keyden is', [
    'Keyden is a free app for storing passwords and other sign-in details, '
        'encrypted, only on the user\'s phone. It uses no accounts, servers, '
        'sync, advertising or analytics, and it has no permission to access '
        'the Internet.',
  ]),
  TermsSection('2. Acceptance', [
    'By creating a vault or restoring a backup, the user states that they '
        'have read and accepted these terms. If they do not accept them, '
        'they must not use the app.',
  ]),
  TermsSection('3. Provided "as is" and without warranties', [
    'The app is provided free of charge, "as is" and "as available", '
        'without warranties of any kind, express or implied, including '
        'uninterrupted operation, freedom from errors, fitness for a '
        'particular purpose or absolute security.',
    'No computer system is completely secure. Keyden uses standard '
        'encryption (AES-256-GCM and Argon2id), but it cannot guarantee that '
        'the data will not be obtained by third parties in every '
        'circumstance.',
  ]),
  TermsSection("4. The user's responsibilities", [
    'The user is solely responsible for:',
    '• The security of their phone: screen lock, system updates, not '
        'installing malicious apps and not using the app on a rooted or '
        'modified phone.',
    '• Choosing a strong master password, remembering it and not sharing '
        'it. The master password is not stored anywhere and cannot be '
        'recovered.',
    '• Making and keeping backups. If the phone is lost, reset or replaced, '
        'or the app is uninstalled without a backup, the data is lost '
        'permanently.',
    '• The people they allow to use their phone, their fingerprint or their '
        'screen lock.',
    '• How they use the data they store and the data they copy to the '
        'clipboard.',
  ]),
  TermsSection('5. Known limitations', [
    'While the vault is open, the decrypted data is in the phone\'s memory. '
        'A phone with malicious software, with root access or in someone '
        'else\'s hands while unlocked may expose that data. What is copied to '
        'the clipboard can be read by other apps or by the keyboard. These '
        'and other limitations are described in "Security and limitations", '
        'inside the app.',
  ]),
  TermsSection('6. Limitation of liability', [
    'To the maximum extent permitted by applicable law, the developer of '
        'Keyden shall not be liable for:',
    '• The loss or alteration of, or inability to access, the stored data, '
        'including forgetting the master password.',
    '• Unauthorized access to the data resulting from the compromise, '
        'theft, loss or misuse of the user\'s phone, its operating system, '
        'other apps or their backups.',
    '• Direct, indirect, incidental, special or consequential damages, '
        'including financial losses, arising from the use of or inability to '
        'use the app.',
    'Nothing in these terms excludes or limits any liability that cannot be '
        'excluded or limited under applicable law, nor any rights that the '
        'law grants the user and that cannot be waived.',
  ]),
  TermsSection('7. Privacy', [
    'Keyden does not collect, store off the phone or send any personal or '
        'usage data. The developer has no access to the user\'s vault, master '
        'password or backups.',
  ]),
  TermsSection('8. Exported backups and contact', [
    'PDF backups with QR codes contain encrypted data. Anyone who has '
        'the file and corresponding password may restore its contents. '
        'Users should protect backups when saving, printing or sharing '
        'them through other services.',
    'Privacy policy: https://github.com/gmatiascr62/cassaforte/blob/main/docs/PRIVACY.md. '
        'Contact: gmatiascr62@gmail.com.',
  ]),
  TermsSection('9. Changes and end of service', [
    'The app may be changed, stop being updated or stop being distributed '
        'at any time. These terms may be updated; when they change, the app '
        'will ask you to accept them again to keep using it.',
  ]),
];

/// Los términos en el idioma de la app: español o inglés.
List<TermsSection> termsFor(String languageCode) =>
    languageCode == 'es' ? termsOfUse : termsOfUseEn;

String termsDateFor(String languageCode) =>
    languageCode == 'es' ? termsDate : termsDateEn;

/// Recuerda si se aceptó la versión vigente de los términos. Se guarda en
/// un archivo sin cifrar (no contiene datos personales): versión y fecha.
class TermsAcceptance {
  TermsAcceptance(this._store);

  final VaultStore _store;

  Future<bool> isAccepted() async {
    try {
      if (!await _store.exists()) return false;
      final doc = jsonDecode(utf8.decode(await _store.read()));
      return doc is Map<String, Object?> && doc['version'] == termsVersion;
    } catch (_) {
      return false;
    }
  }

  Future<void> accept() => _store.writeAtomic(
    Uint8List.fromList(
      utf8.encode(
        jsonEncode({
          'version': termsVersion,
          'acceptedAt': DateTime.now().toUtc().toIso8601String(),
        }),
      ),
    ),
  );
}
