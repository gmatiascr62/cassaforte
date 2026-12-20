// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Keyden';

  @override
  String get restoreDoneTitle => 'Restauración completada';

  @override
  String restoreDoneBody(int count) {
    return 'Se recuperaron $count cuenta(s). Tu contraseña maestra es la que usaste para abrir la copia.';
  }

  @override
  String get ok => 'Aceptar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get biometricChangedReenable =>
      'Cambiaron las huellas o el bloqueo del teléfono: confirmá para volver a activar la huella.';

  @override
  String get termsTitle => 'Términos de uso';

  @override
  String get termsAcceptPrompt =>
      'Para seguir usando Keyden, leé y aceptá los Términos de uso. La app se ofrece gratis y «tal cual», y vos sos responsable de la seguridad de tu teléfono, tu contraseña maestra y tus copias.';

  @override
  String get termsRead => 'Leer';

  @override
  String get termsDecline => 'No acepto';

  @override
  String get termsAccept => 'Acepto';

  @override
  String get saved => 'Guardado.';

  @override
  String get copyPassword => 'Copiar contraseña';

  @override
  String get passwordCopied => 'Contraseña copiada';

  @override
  String get passwordGenerator => 'Generador de contraseñas';

  @override
  String get settingsAndBackups => 'Ajustes y copias';

  @override
  String get lockNow => 'Bloquear';

  @override
  String get add => 'Añadir';

  @override
  String get search => 'Buscar';

  @override
  String get clearSearch => 'Borrar búsqueda';

  @override
  String get emptyVault =>
      'Todavía no guardaste nada.\nPulsa «Añadir» para guardar una sesión, una tarjeta o un contacto.';

  @override
  String get noSearchResults => 'Nada coincide con la búsqueda.';

  @override
  String get copyCardNumber => 'Copiar número de tarjeta';

  @override
  String get cardNumberCopied => 'Número de tarjeta copiado';

  @override
  String get copyContact => 'Copiar contacto';

  @override
  String get contactCopied => 'Contacto copiado';

  @override
  String get timerStopped => 'Volvió el bloqueo normal.';

  @override
  String timerStarted(String duration) {
    return 'Desbloqueada por $duration: podés salir y volver sin huella ni contraseña.';
  }

  @override
  String timerStart(String duration) {
    return 'Desbloquear por $duration';
  }

  @override
  String timerRunning(String left) {
    return 'Desbloqueada: quedan $left. Tocá para volver al bloqueo normal.';
  }

  @override
  String minutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutos',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get hidePassword => 'Ocultar contraseña';

  @override
  String get showPassword => 'Mostrar contraseña';

  @override
  String get recoveryWarning =>
      'Keyden no guarda tu contraseña maestra ni tiene copias en la nube. Si la olvidas, o si se pierden los datos del móvil (al desinstalar la aplicación, borrar sus datos, restablecer o perder el teléfono), no habrá forma de recuperar tus contraseñas.';

  @override
  String copiedWillClear(String what, String when) {
    return '$what. Se borrará del portapapeles en $when si no copias otra cosa.';
  }

  @override
  String get masterPassword => 'Contraseña maestra';

  @override
  String get typeLogin => 'Sesión';

  @override
  String get typeCard => 'Tarjeta';

  @override
  String get typeContact => 'Contacto';

  @override
  String get fieldCardNumber => 'Número de tarjeta';

  @override
  String get fieldExpiry => 'Vencimiento';

  @override
  String get fieldExpiryHint => 'MM/AA';

  @override
  String get fieldHolder => 'Nombre del titular';

  @override
  String get fieldCvv => 'Código de seguridad';

  @override
  String get fieldCvvHint => 'Los 3 o 4 números de atrás';

  @override
  String get fieldPhone => 'Teléfono';

  @override
  String get fieldEmail => 'Email';

  @override
  String get fieldAddress => 'Dirección';

  @override
  String get fieldUsername => 'Usuario';

  @override
  String get fieldPassword => 'Contraseña';

  @override
  String get fieldName => 'Nombre';

  @override
  String get fieldWebsite => 'Dirección web';

  @override
  String get fieldNotes => 'Notas';

  @override
  String removeFieldTitle(String field) {
    return '¿Quitar «$field»?';
  }

  @override
  String get removeFieldBody => 'Se borrará lo que escribiste en este campo.';

  @override
  String get remove => 'Quitar';

  @override
  String movedToExtraFields(int count, String fields, String type) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pasaron',
      one: 'pasó',
    );
    return '$type: $fields $_temp0 a campos adicionales.';
  }

  @override
  String get saveFailed => 'No se pudo guardar. No se ha perdido nada.';

  @override
  String hideField(String field) {
    return 'Ocultar $field';
  }

  @override
  String showField(String field) {
    return 'Mostrar $field';
  }

  @override
  String removeField(String field) {
    return 'Quitar $field';
  }

  @override
  String copyField(String field) {
    return 'Copiar $field';
  }

  @override
  String fieldCopied(String field) {
    return '$field: copiado';
  }

  @override
  String get enterCardNumber => 'Indicá el número de tarjeta.';

  @override
  String get fieldRequired => 'Completá este campo.';

  @override
  String get onlyDigits => 'Solo números.';

  @override
  String get expiryFormat => 'Escribilo como MM/AA (por ejemplo, 08/29).';

  @override
  String get newLogin => 'Nueva sesión';

  @override
  String get newCard => 'Nueva tarjeta';

  @override
  String get newContact => 'Nuevo contacto';

  @override
  String get editLogin => 'Editar sesión';

  @override
  String get editCard => 'Editar tarjeta';

  @override
  String get editContact => 'Editar contacto';

  @override
  String get save => 'Guardar';

  @override
  String get saving => 'Guardando…';

  @override
  String get entryType => 'Tipo';

  @override
  String get nameRequiredLabel => 'Nombre *';

  @override
  String get nameHintLogin => 'Por ejemplo: Banco, Correo, Netflix…';

  @override
  String get nameHintCard => 'Por ejemplo: Visa Banco Nación';

  @override
  String get enterName => 'Indicá un nombre.';

  @override
  String get passwordRequiredLabel => 'Contraseña *';

  @override
  String get enterPassword => 'Indicá la contraseña.';

  @override
  String get addField => 'Añadir campo';

  @override
  String get generatePassword => 'Generar contraseña';

  @override
  String get enterFieldName => 'Escribí un nombre.';

  @override
  String get newField => 'Nuevo campo';

  @override
  String get fieldNameLabel => 'Nombre del campo';

  @override
  String get fieldNameHint => 'Ej.: PIN, Número de cliente';

  @override
  String get hideLikePassword => 'Ocultarlo como una contraseña';

  @override
  String get deleteLoginTitle => '¿Eliminar la sesión?';

  @override
  String get deleteCardTitle => '¿Eliminar la tarjeta?';

  @override
  String get deleteContactTitle => '¿Eliminar el contacto?';

  @override
  String deleteBody(String name) {
    return 'Se eliminará «$name» de la bóveda. Esta acción no se puede deshacer.';
  }

  @override
  String get delete => 'Eliminar';

  @override
  String deleted(String name) {
    return 'Eliminado: «$name».';
  }

  @override
  String get deleteFailed => 'No se pudo eliminar.';

  @override
  String get entryGone => 'Ya no existe.';

  @override
  String get edit => 'Editar';

  @override
  String get copyUsername => 'Copiar usuario';

  @override
  String get usernameCopied => 'Usuario copiado';

  @override
  String get copyWholeContact => 'Copiar contacto entero';

  @override
  String modifiedAt(String date) {
    return 'Modificada: $date';
  }

  @override
  String get mustConfirmWarning => 'Debes confirmar que has leído el aviso.';

  @override
  String get mustAcceptTerms => 'Debes aceptar los Términos de uso.';

  @override
  String get vaultAlreadyExists =>
      'Ya existe una bóveda; no se ha sobrescrito.';

  @override
  String get createVaultFailed =>
      'No se pudo crear la bóveda. Inténtalo de nuevo.';

  @override
  String get acceptTermsFirst => 'Primero aceptá los Términos de uso.';

  @override
  String get termsCheckbox => 'Leí y acepto los Términos de uso.';

  @override
  String get readTerms => 'Leer los Términos de uso';

  @override
  String get welcome => 'Bienvenido a Keyden';

  @override
  String get welcomeSubtitle =>
      'Tus cuentas se guardan cifradas solo en este teléfono.';

  @override
  String get createNewVault => 'Crear bóveda nueva';

  @override
  String get recoverPasswords => 'Recuperar mis contraseñas';

  @override
  String get recoverHint =>
      'Usá «Recuperar» si tenés una copia de seguridad en PDF (o impresa) de otro teléfono.';

  @override
  String get chooseMasterPassword =>
      'Elegí una contraseña maestra larga que puedas recordar; una frase de varias palabras es una buena opción.';

  @override
  String masterPasswordMin(int count) {
    return 'Mínimo $count caracteres.';
  }

  @override
  String masterPasswordTooShort(int count) {
    return 'Usa al menos $count caracteres.';
  }

  @override
  String get repeatMasterPassword => 'Repite la contraseña maestra';

  @override
  String get passwordsDontMatch => 'Las contraseñas no coinciden.';

  @override
  String get understandNoRecovery =>
      'Entiendo que si olvido la contraseña maestra o pierdo los datos del móvil no podré recuperar la bóveda.';

  @override
  String get protectingVault => 'Protegiendo la bóveda…';

  @override
  String get createVault => 'Crear bóveda';

  @override
  String get biometricInvalidated =>
      'Cambiaron las huellas o el bloqueo de pantalla del teléfono y Android anuló la llave por seguridad. Escribí la contraseña maestra; después vas a poder volver a activar la huella.';

  @override
  String biometricFailed(String reason) {
    return 'No se pudo usar la huella: $reason';
  }

  @override
  String get vaultCorrupted =>
      'El archivo de la bóveda está dañado o no es válido. No se ha modificado.';

  @override
  String get biometricOpenFailed => 'No se pudo abrir la bóveda con la huella.';

  @override
  String get typeMasterPassword => 'Escribe la contraseña maestra.';

  @override
  String get wrongPassword => 'Contraseña incorrecta o archivo alterado.';

  @override
  String get openFailed => 'No se pudo abrir la bóveda.';

  @override
  String get vaultLocked => 'La bóveda está bloqueada.';

  @override
  String get opening => 'Abriendo…';

  @override
  String get unlock => 'Desbloquear';

  @override
  String get useBiometric => 'Usar huella o patrón';

  @override
  String get forgotMasterNoRecovery =>
      'Si olvidas la contraseña maestra no hay forma de recuperar la bóveda.';

  @override
  String get biometricDisabled => 'Desbloqueo con huella desactivado.';

  @override
  String get unlockTimerTitle => 'Cronómetro de desbloqueo';

  @override
  String get settingSaveFailed => 'No se pudo guardar el ajuste.';

  @override
  String get settings => 'Ajustes';

  @override
  String get unlockSection => 'Desbloqueo';

  @override
  String get biometricSetting => 'Huella o patrón del teléfono';

  @override
  String get checking => 'Comprobando…';

  @override
  String get biometricSettingInfo =>
      'Abrí la bóveda sin escribir la contraseña maestra. Si cambian las huellas del teléfono se pedirá la contraseña maestra.';

  @override
  String unlockTimerInfo(String duration) {
    return '$duration. Al tocar el cronómetro de la pantalla principal, durante ese tiempo podés salir y volver sin huella ni contraseña.';
  }

  @override
  String get backupsSection => 'Copias de seguridad';

  @override
  String get exportBackup => 'Exportar copia de seguridad';

  @override
  String get exportBackupInfo =>
      'PDF con códigos QR cifrados con tu contraseña maestra. Imprimilo o guardalo fuera del teléfono para no perder tus cuentas.';

  @override
  String get importBackup => 'Importar copia de seguridad';

  @override
  String get importBackupInfo =>
      'Fusiona o reemplaza las cuentas con las de una copia (PDF, códigos QR o archivo .cassaforte anterior).';

  @override
  String get securityInfo => 'Seguridad y limitaciones';

  @override
  String get biometricEnabled => 'Desbloqueo con huella o patrón activado.';

  @override
  String biometricEnableFailedReason(String reason) {
    return 'No se pudo activar: $reason';
  }

  @override
  String get biometricEnableFailed =>
      'No se pudo activar el desbloqueo con huella.';

  @override
  String get biometricNotEnrolled =>
      'Configurá una huella o un bloqueo de pantalla (patrón o PIN) en los ajustes del teléfono.';

  @override
  String get biometricUnsupported =>
      'Este teléfono no es compatible (hace falta Android 11 o superior).';

  @override
  String get biometricCheckError =>
      'No se pudo comprobar la huella en este teléfono.';

  @override
  String get offerBiometricTitle => '¿Desbloquear con huella?';

  @override
  String get offerBiometricBody =>
      'Podés abrir Keyden con tu huella o con el patrón del teléfono. La contraseña maestra se seguirá pidiendo para las copias de seguridad y si cambian las huellas del teléfono.';

  @override
  String get notNow => 'Ahora no';

  @override
  String get turnOn => 'Activar';

  @override
  String get usePassword => 'Usar esta contraseña';

  @override
  String get chooseCharTypes => 'Elige al menos un tipo de carácter';

  @override
  String get generateAnother => 'Generar otra';

  @override
  String entropy(int bits) {
    return 'Entropía aproximada: $bits bits';
  }

  @override
  String length(int length) {
    return 'Longitud: $length';
  }

  @override
  String get lowercase => 'Minúsculas (a-z)';

  @override
  String get uppercase => 'Mayúsculas (A-Z)';

  @override
  String get digits => 'Números (0-9)';

  @override
  String get symbols => 'Símbolos (!#\$%…)';

  @override
  String get avoidAmbiguous => 'Evitar caracteres ambiguos';

  @override
  String get avoidAmbiguousInfo => 'Excluye O, 0, o, I, l, 1 y |';

  @override
  String termsVersion(String date, String version) {
    return 'Versión $version · $date';
  }

  @override
  String get howProtected => 'Cómo se protege';

  @override
  String get secEncryption =>
      'Todo el contenido (nombres, usuarios, contraseñas, tarjetas, contactos y notas) se cifra con AES-256-GCM.';

  @override
  String secKdf(int memory, int iterations, int lanes) {
    return 'La clave se deriva de tu contraseña maestra con Argon2id ($memory MiB, $iterations pasadas, $lanes carriles) y una sal aleatoria.';
  }

  @override
  String get secNoStore =>
      'La contraseña maestra nunca se guarda, y la clave nunca se guarda sin cifrar.';

  @override
  String get secLocal =>
      'Los datos solo están en este teléfono: sin cuentas, servidores, sincronización ni permiso de Internet.';

  @override
  String secAutoLock(int minutes) {
    return 'Se bloquea al salir de la aplicación y tras $minutes minutos sin actividad.';
  }

  @override
  String get secScreenshots =>
      'Se impiden capturas de pantalla y los datos se excluyen de las copias de seguridad de Android.';

  @override
  String get secBiometricKey =>
      'Con la huella activada, la clave de la bóveda se guarda cifrada por una llave del chip seguro del teléfono que no se puede extraer y que exige huella o bloqueo de pantalla en cada uso.';

  @override
  String get secPdf =>
      'La copia de seguridad en PDF solo contiene códigos QR cifrados (AES-256-GCM con una clave Argon2id de tu contraseña maestra y una sal propia). No muestra ningún dato de tus cuentas.';

  @override
  String get secCamera =>
      'La cámara solo se usa para escanear los códigos de una copia y se pide en ese momento.';

  @override
  String get limitations => 'Limitaciones';

  @override
  String get limNoRecovery =>
      'No hay recuperación: sin la contraseña maestra la bóveda no se puede abrir.';

  @override
  String get limUninstall =>
      'Desinstalar la aplicación o borrar sus datos elimina la bóveda. Exportá la copia en PDF para no perderla.';

  @override
  String get limMemory =>
      'Mientras está desbloqueada, los datos descifrados están en la memoria del teléfono. Un móvil con malware o con root puede leerlos.';

  @override
  String get limClipboard =>
      'Al copiar, otras aplicaciones o el teclado podrían leer el portapapeles. Se intenta borrar a los 2 minutos, pero si la aplicación está en segundo plano Android puede impedirlo hasta que vuelvas.';

  @override
  String get limWeakPassword =>
      'Una contraseña maestra débil puede adivinarse si alguien obtiene el archivo cifrado.';

  @override
  String get limBackupPassword =>
      'Una copia exportada (el PDF o la hoja impresa) es tan segura como tu contraseña maestra: quien la consiga puede intentar adivinarla sin límite. Nunca la escribas en la misma hoja.';

  @override
  String get limBackupStale =>
      'La copia no se actualiza sola: volvé a exportarla cuando cambies tus cuentas. Pide la contraseña maestra que tenías al hacerla.';

  @override
  String get limBiometricPin =>
      'Con la huella activada, quien conozca el patrón o PIN del teléfono también puede abrir Keyden.';

  @override
  String get limTimer =>
      'Mientras corre el cronómetro de desbloqueo, quien tenga tu teléfono desbloqueado puede abrir Keyden sin huella ni contraseña. Al terminar vuelve el bloqueo normal; si Android cierra la app antes, se pide desbloquear igual.';

  @override
  String get limKeyRevoked =>
      'Si cambian las huellas o el bloqueo de pantalla, Android anula la llave y hay que usar la contraseña maestra.';

  @override
  String get limDrafts =>
      'Lo que estés escribiendo en un formulario se conserva en memoria mientras la bóveda está bloqueada, para que no lo pierdas al volver.';

  @override
  String get exportWarning =>
      'Se va a crear un PDF con códigos QR que contienen todas tus cuentas, cifradas con tu contraseña maestra actual.\n\n• Guardalo fuera del teléfono o imprimilo y conservalo en un lugar seguro: si perdés el teléfono, es la única forma de recuperar tus cuentas.\n• Para restaurarlo vas a necesitar la contraseña maestra que tenés hoy, aunque después la cambies.\n• Nunca escribas la contraseña maestra en la misma hoja.\n• La copia no se actualiza sola: volvé a exportarla cuando agregues o cambies cuentas.';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get confirmMasterPassword => 'Confirmá tu contraseña maestra';

  @override
  String get backupEncryptedWith => 'La copia se cifra con esta contraseña.';

  @override
  String get createBackup => 'Crear copia';

  @override
  String get generatingBackup => 'Generando la copia cifrada…';

  @override
  String get wrongPasswordShort => 'Contraseña incorrecta.';

  @override
  String get backupFailed => 'No se pudo crear la copia.';

  @override
  String get pdfSaved => 'PDF guardado.';

  @override
  String get pdfSaveFailed => 'No se pudo guardar el PDF.';

  @override
  String get actionFailed => 'No se pudo completar.';

  @override
  String get backupTitle => 'Copia de seguridad';

  @override
  String get backupReady => 'Copia lista';

  @override
  String backupSummary(int codes, int pages, String id) {
    return '$codes código(s) QR en $pages hoja(s) · Copia $id';
  }

  @override
  String get backupKeepSafe =>
      'Guardá el PDF fuera del teléfono (en tu computadora, un pendrive o la nube) o imprimilo. Sin esta copia y sin tu contraseña maestra no vas a poder recuperar tus cuentas en otro teléfono.';

  @override
  String get savePdf => 'Guardar PDF';

  @override
  String get print => 'Imprimir';

  @override
  String get share => 'Compartir';

  @override
  String get done => 'Listo';

  @override
  String pdfPageHeader(String id, int page, int pages) {
    return 'Keyden - Copia $id - Hoja $page de $pages';
  }

  @override
  String get backupFilePrefix => 'keyden-copia';

  @override
  String get scanHint =>
      'Apuntá a un código por vez y acercate hasta que ocupe casi toda la imagen.';

  @override
  String get codeRead => 'Código leído.';

  @override
  String get codeDuplicate => 'Ese código ya estaba leído.';

  @override
  String codeOtherCopy(String id) {
    return 'Ese código es de otra copia (no coincide con la copia $id…).';
  }

  @override
  String get codeInvalid => 'No es un código de Keyden o no se leyó bien.';

  @override
  String get codeConflict =>
      'Ese código no coincide con uno ya leído: la copia puede estar alterada.';

  @override
  String get scanRestarted => 'Empezamos de nuevo: escaneá cualquier código.';

  @override
  String get scanQrCodes => 'Escanear códigos QR';

  @override
  String get retry => 'Reintentar';

  @override
  String get scanAnyCode => 'Escaneá cualquier código de la copia';

  @override
  String codesScanned(int received, int total) {
    return '$received de $total códigos escaneados';
  }

  @override
  String missingList(String list) {
    return 'Faltan: $list';
  }

  @override
  String get startOver => 'Empezar de nuevo';

  @override
  String get cameraNoAccess => 'No se pudo acceder a la cámara.';

  @override
  String get cameraNone => 'Este teléfono no tiene cámara.';

  @override
  String get cameraPermissionDenied =>
      'Keyden no tiene permiso para usar la cámara. Podés activarlo en Ajustes del teléfono › Aplicaciones › Keyden › Permisos, o elegir el archivo PDF.';

  @override
  String get cameraOpenFailed => 'No se pudo abrir la cámara.';

  @override
  String get errTooLarge => 'La copia es demasiado grande';

  @override
  String get errInvalidContent => 'El contenido de la copia no es válido';

  @override
  String get errInvalidSize => 'Tamaño de copia no válido';

  @override
  String get errNotKeyden => 'No es una copia de Keyden';

  @override
  String get errUnsupportedVersion => 'Versión de copia no compatible';

  @override
  String get errInvalidParams => 'Parámetros de cifrado no válidos';

  @override
  String get errBadCompression => 'Datos comprimidos no válidos';

  @override
  String get errDecompressedTooLarge =>
      'Los datos descomprimidos superan el límite';

  @override
  String get errNotPdf => 'El archivo no es un PDF válido';

  @override
  String get errPdfUnreadable => 'No se pudo leer el PDF';

  @override
  String get errPdfNoPages => 'El PDF no tiene páginas';

  @override
  String get errPdfNoCodes =>
      'El PDF no contiene códigos de una copia de Keyden';

  @override
  String get errPdfForeignCodes =>
      'Los códigos del PDF no son de esta copia o están dañados';

  @override
  String errMissingCodes(String list) {
    return 'Faltan códigos: $list';
  }

  @override
  String get errDamagedCodes =>
      'Los códigos están dañados o mezclados con otra copia';

  @override
  String get fileReadFailed => 'No se pudo leer el archivo.';

  @override
  String get notPdfOrBackup =>
      'El archivo no es un PDF ni una copia de Keyden válida.';

  @override
  String get readingPdf => 'Leyendo el PDF…';

  @override
  String pdfProgress(int page, int received, String total) {
    return 'Hoja $page leída · $received de $total códigos';
  }

  @override
  String missingCodesScan(int count) {
    return 'Faltan $count códigos de la copia. Podés escanearlos con la cámara.';
  }

  @override
  String readBackupAgain(String error) {
    return '$error. Volvé a leer la copia.';
  }

  @override
  String get enterBackupPassword =>
      'Escribí la contraseña maestra que tenías cuando hiciste la copia.';

  @override
  String get recover => 'Recuperar';

  @override
  String get decryptingBackup => 'Descifrando la copia…';

  @override
  String get wrongBackupPassword =>
      'Contraseña incorrecta (o la copia está alterada). Probá de nuevo.';

  @override
  String get savingAccounts => 'Guardando tus cuentas en este teléfono…';

  @override
  String get vaultExistsNoOverwrite =>
      'Ya existe una bóveda; no se sobrescribe.';

  @override
  String get restoreSaveFailed =>
      'No se pudo guardar la bóveda. No se modificó nada; probá de nuevo.';

  @override
  String get importBackupTitle => 'Importar copia';

  @override
  String importChoice(int count) {
    return 'La copia tiene $count cuenta(s).\n\n• Fusionar: añade las que faltan y actualiza las que en la copia son más recientes.\n• Reemplazar: borra las cuentas actuales y deja solo las de la copia.\n\nTu contraseña maestra actual no cambia.';
  }

  @override
  String get replace => 'Reemplazar';

  @override
  String get merge => 'Fusionar';

  @override
  String vaultReplaced(int count) {
    return 'Bóveda reemplazada: $count cuenta(s).';
  }

  @override
  String importedSummary(int added, int updated) {
    return 'Importadas $added nueva(s) y $updated actualizada(s).';
  }

  @override
  String get importFailed => 'No se pudo importar. No se modificó nada.';

  @override
  String get legacyBackupPrompt =>
      'Este archivo es una copia de una versión anterior. Escribí la contraseña maestra con la que se hizo.';

  @override
  String get openBackup => 'Abrir copia';

  @override
  String get open => 'Abrir';

  @override
  String get wrongPasswordRetry =>
      'Contraseña incorrecta o archivo alterado. Probá de nuevo.';

  @override
  String get recoveryIntro =>
      'Usá la copia de seguridad en PDF que exportaste con Keyden (o la hoja impresa) y la contraseña maestra que tenías al hacerla.';

  @override
  String get scanQrInfo =>
      'Con la cámara, desde la hoja impresa o desde otra pantalla. En cualquier orden.';

  @override
  String get choosePdf => 'Seleccionar archivo PDF';

  @override
  String get choosePdfInfo =>
      'El PDF de la copia. También acepta archivos .cassaforte de versiones anteriores.';

  @override
  String codesRead(int received, int total) {
    return '$received de $total códigos leídos';
  }
}
