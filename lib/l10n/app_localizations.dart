import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  /// Nombre de la app; no se traduce.
  ///
  /// In es, this message translates to:
  /// **'Keyden'**
  String get appName;

  /// No description provided for @restoreDoneTitle.
  ///
  /// In es, this message translates to:
  /// **'Restauración completada'**
  String get restoreDoneTitle;

  /// No description provided for @restoreDoneBody.
  ///
  /// In es, this message translates to:
  /// **'Se recuperaron {count} cuenta(s). Tu contraseña maestra es la que usaste para abrir la copia.'**
  String restoreDoneBody(int count);

  /// No description provided for @ok.
  ///
  /// In es, this message translates to:
  /// **'Aceptar'**
  String get ok;

  /// No description provided for @cancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// No description provided for @biometricChangedReenable.
  ///
  /// In es, this message translates to:
  /// **'Cambiaron las huellas o el bloqueo del teléfono: confirmá para volver a activar la huella.'**
  String get biometricChangedReenable;

  /// No description provided for @termsTitle.
  ///
  /// In es, this message translates to:
  /// **'Términos de uso'**
  String get termsTitle;

  /// No description provided for @termsAcceptPrompt.
  ///
  /// In es, this message translates to:
  /// **'Para seguir usando Keyden, leé y aceptá los Términos de uso. La app se ofrece gratis y «tal cual», y vos sos responsable de la seguridad de tu teléfono, tu contraseña maestra y tus copias.'**
  String get termsAcceptPrompt;

  /// No description provided for @termsRead.
  ///
  /// In es, this message translates to:
  /// **'Leer'**
  String get termsRead;

  /// No description provided for @termsDecline.
  ///
  /// In es, this message translates to:
  /// **'No acepto'**
  String get termsDecline;

  /// No description provided for @termsAccept.
  ///
  /// In es, this message translates to:
  /// **'Acepto'**
  String get termsAccept;

  /// No description provided for @saved.
  ///
  /// In es, this message translates to:
  /// **'Guardado.'**
  String get saved;

  /// No description provided for @copyPassword.
  ///
  /// In es, this message translates to:
  /// **'Copiar contraseña'**
  String get copyPassword;

  /// No description provided for @passwordCopied.
  ///
  /// In es, this message translates to:
  /// **'Contraseña copiada'**
  String get passwordCopied;

  /// No description provided for @passwordGenerator.
  ///
  /// In es, this message translates to:
  /// **'Generador de contraseñas'**
  String get passwordGenerator;

  /// No description provided for @settingsAndBackups.
  ///
  /// In es, this message translates to:
  /// **'Ajustes y copias'**
  String get settingsAndBackups;

  /// No description provided for @lockNow.
  ///
  /// In es, this message translates to:
  /// **'Bloquear'**
  String get lockNow;

  /// No description provided for @add.
  ///
  /// In es, this message translates to:
  /// **'Añadir'**
  String get add;

  /// No description provided for @search.
  ///
  /// In es, this message translates to:
  /// **'Buscar'**
  String get search;

  /// No description provided for @clearSearch.
  ///
  /// In es, this message translates to:
  /// **'Borrar búsqueda'**
  String get clearSearch;

  /// No description provided for @emptyVault.
  ///
  /// In es, this message translates to:
  /// **'Todavía no guardaste nada.\nPulsa «Añadir» para guardar una sesión, una tarjeta o un contacto.'**
  String get emptyVault;

  /// No description provided for @noSearchResults.
  ///
  /// In es, this message translates to:
  /// **'Nada coincide con la búsqueda.'**
  String get noSearchResults;

  /// No description provided for @copyCardNumber.
  ///
  /// In es, this message translates to:
  /// **'Copiar número de tarjeta'**
  String get copyCardNumber;

  /// No description provided for @cardNumberCopied.
  ///
  /// In es, this message translates to:
  /// **'Número de tarjeta copiado'**
  String get cardNumberCopied;

  /// No description provided for @copyContact.
  ///
  /// In es, this message translates to:
  /// **'Copiar contacto'**
  String get copyContact;

  /// No description provided for @contactCopied.
  ///
  /// In es, this message translates to:
  /// **'Contacto copiado'**
  String get contactCopied;

  /// No description provided for @timerStopped.
  ///
  /// In es, this message translates to:
  /// **'Volvió el bloqueo normal.'**
  String get timerStopped;

  /// No description provided for @timerStarted.
  ///
  /// In es, this message translates to:
  /// **'Desbloqueada por {duration}: podés salir y volver sin huella ni contraseña.'**
  String timerStarted(String duration);

  /// No description provided for @timerStart.
  ///
  /// In es, this message translates to:
  /// **'Desbloquear por {duration}'**
  String timerStart(String duration);

  /// No description provided for @timerRunning.
  ///
  /// In es, this message translates to:
  /// **'Desbloqueada: quedan {left}. Tocá para volver al bloqueo normal.'**
  String timerRunning(String left);

  /// No description provided for @minutes.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 minuto} other{{count} minutos}}'**
  String minutes(int count);

  /// No description provided for @hidePassword.
  ///
  /// In es, this message translates to:
  /// **'Ocultar contraseña'**
  String get hidePassword;

  /// No description provided for @showPassword.
  ///
  /// In es, this message translates to:
  /// **'Mostrar contraseña'**
  String get showPassword;

  /// No description provided for @recoveryWarning.
  ///
  /// In es, this message translates to:
  /// **'Keyden no guarda tu contraseña maestra ni tiene copias en la nube. Si la olvidas, o si se pierden los datos del móvil (al desinstalar la aplicación, borrar sus datos, restablecer o perder el teléfono), no habrá forma de recuperar tus contraseñas.'**
  String get recoveryWarning;

  /// No description provided for @copiedWillClear.
  ///
  /// In es, this message translates to:
  /// **'{what}. Se borrará del portapapeles en {when} si no copias otra cosa.'**
  String copiedWillClear(String what, String when);

  /// No description provided for @masterPassword.
  ///
  /// In es, this message translates to:
  /// **'Contraseña maestra'**
  String get masterPassword;

  /// No description provided for @typeLogin.
  ///
  /// In es, this message translates to:
  /// **'Sesión'**
  String get typeLogin;

  /// No description provided for @typeCard.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta'**
  String get typeCard;

  /// No description provided for @typeContact.
  ///
  /// In es, this message translates to:
  /// **'Contacto'**
  String get typeContact;

  /// No description provided for @fieldCardNumber.
  ///
  /// In es, this message translates to:
  /// **'Número de tarjeta'**
  String get fieldCardNumber;

  /// No description provided for @fieldExpiry.
  ///
  /// In es, this message translates to:
  /// **'Vencimiento'**
  String get fieldExpiry;

  /// No description provided for @fieldExpiryHint.
  ///
  /// In es, this message translates to:
  /// **'MM/AA'**
  String get fieldExpiryHint;

  /// No description provided for @fieldHolder.
  ///
  /// In es, this message translates to:
  /// **'Nombre del titular'**
  String get fieldHolder;

  /// No description provided for @fieldCvv.
  ///
  /// In es, this message translates to:
  /// **'Código de seguridad'**
  String get fieldCvv;

  /// No description provided for @fieldCvvHint.
  ///
  /// In es, this message translates to:
  /// **'Los 3 o 4 números de atrás'**
  String get fieldCvvHint;

  /// No description provided for @fieldPhone.
  ///
  /// In es, this message translates to:
  /// **'Teléfono'**
  String get fieldPhone;

  /// No description provided for @fieldEmail.
  ///
  /// In es, this message translates to:
  /// **'Email'**
  String get fieldEmail;

  /// No description provided for @fieldAddress.
  ///
  /// In es, this message translates to:
  /// **'Dirección'**
  String get fieldAddress;

  /// No description provided for @fieldUsername.
  ///
  /// In es, this message translates to:
  /// **'Usuario'**
  String get fieldUsername;

  /// No description provided for @fieldPassword.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get fieldPassword;

  /// No description provided for @fieldName.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get fieldName;

  /// No description provided for @fieldWebsite.
  ///
  /// In es, this message translates to:
  /// **'Dirección web'**
  String get fieldWebsite;

  /// No description provided for @fieldNotes.
  ///
  /// In es, this message translates to:
  /// **'Notas'**
  String get fieldNotes;

  /// No description provided for @removeFieldTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Quitar «{field}»?'**
  String removeFieldTitle(String field);

  /// No description provided for @removeFieldBody.
  ///
  /// In es, this message translates to:
  /// **'Se borrará lo que escribiste en este campo.'**
  String get removeFieldBody;

  /// No description provided for @remove.
  ///
  /// In es, this message translates to:
  /// **'Quitar'**
  String get remove;

  /// No description provided for @movedToExtraFields.
  ///
  /// In es, this message translates to:
  /// **'{type}: {fields} {count, plural, =1{pasó} other{pasaron}} a campos adicionales.'**
  String movedToExtraFields(int count, String fields, String type);

  /// No description provided for @saveFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar. No se ha perdido nada.'**
  String get saveFailed;

  /// No description provided for @hideField.
  ///
  /// In es, this message translates to:
  /// **'Ocultar {field}'**
  String hideField(String field);

  /// No description provided for @showField.
  ///
  /// In es, this message translates to:
  /// **'Mostrar {field}'**
  String showField(String field);

  /// No description provided for @removeField.
  ///
  /// In es, this message translates to:
  /// **'Quitar {field}'**
  String removeField(String field);

  /// No description provided for @copyField.
  ///
  /// In es, this message translates to:
  /// **'Copiar {field}'**
  String copyField(String field);

  /// No description provided for @fieldCopied.
  ///
  /// In es, this message translates to:
  /// **'{field}: copiado'**
  String fieldCopied(String field);

  /// No description provided for @enterCardNumber.
  ///
  /// In es, this message translates to:
  /// **'Indicá el número de tarjeta.'**
  String get enterCardNumber;

  /// No description provided for @fieldRequired.
  ///
  /// In es, this message translates to:
  /// **'Completá este campo.'**
  String get fieldRequired;

  /// No description provided for @onlyDigits.
  ///
  /// In es, this message translates to:
  /// **'Solo números.'**
  String get onlyDigits;

  /// No description provided for @expiryFormat.
  ///
  /// In es, this message translates to:
  /// **'Escribilo como MM/AA (por ejemplo, 08/29).'**
  String get expiryFormat;

  /// No description provided for @newLogin.
  ///
  /// In es, this message translates to:
  /// **'Nueva sesión'**
  String get newLogin;

  /// No description provided for @newCard.
  ///
  /// In es, this message translates to:
  /// **'Nueva tarjeta'**
  String get newCard;

  /// No description provided for @newContact.
  ///
  /// In es, this message translates to:
  /// **'Nuevo contacto'**
  String get newContact;

  /// No description provided for @editLogin.
  ///
  /// In es, this message translates to:
  /// **'Editar sesión'**
  String get editLogin;

  /// No description provided for @editCard.
  ///
  /// In es, this message translates to:
  /// **'Editar tarjeta'**
  String get editCard;

  /// No description provided for @editContact.
  ///
  /// In es, this message translates to:
  /// **'Editar contacto'**
  String get editContact;

  /// No description provided for @save.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get save;

  /// No description provided for @saving.
  ///
  /// In es, this message translates to:
  /// **'Guardando…'**
  String get saving;

  /// No description provided for @entryType.
  ///
  /// In es, this message translates to:
  /// **'Tipo'**
  String get entryType;

  /// No description provided for @nameRequiredLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre *'**
  String get nameRequiredLabel;

  /// No description provided for @nameHintLogin.
  ///
  /// In es, this message translates to:
  /// **'Por ejemplo: Banco, Correo, Netflix…'**
  String get nameHintLogin;

  /// No description provided for @nameHintCard.
  ///
  /// In es, this message translates to:
  /// **'Por ejemplo: Visa Banco Nación'**
  String get nameHintCard;

  /// No description provided for @enterName.
  ///
  /// In es, this message translates to:
  /// **'Indicá un nombre.'**
  String get enterName;

  /// No description provided for @passwordRequiredLabel.
  ///
  /// In es, this message translates to:
  /// **'Contraseña *'**
  String get passwordRequiredLabel;

  /// No description provided for @enterPassword.
  ///
  /// In es, this message translates to:
  /// **'Indicá la contraseña.'**
  String get enterPassword;

  /// No description provided for @addField.
  ///
  /// In es, this message translates to:
  /// **'Añadir campo'**
  String get addField;

  /// No description provided for @generatePassword.
  ///
  /// In es, this message translates to:
  /// **'Generar contraseña'**
  String get generatePassword;

  /// No description provided for @enterFieldName.
  ///
  /// In es, this message translates to:
  /// **'Escribí un nombre.'**
  String get enterFieldName;

  /// No description provided for @newField.
  ///
  /// In es, this message translates to:
  /// **'Nuevo campo'**
  String get newField;

  /// No description provided for @fieldNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre del campo'**
  String get fieldNameLabel;

  /// No description provided for @fieldNameHint.
  ///
  /// In es, this message translates to:
  /// **'Ej.: PIN, Número de cliente'**
  String get fieldNameHint;

  /// No description provided for @hideLikePassword.
  ///
  /// In es, this message translates to:
  /// **'Ocultarlo como una contraseña'**
  String get hideLikePassword;

  /// No description provided for @deleteLoginTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar la sesión?'**
  String get deleteLoginTitle;

  /// No description provided for @deleteCardTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar la tarjeta?'**
  String get deleteCardTitle;

  /// No description provided for @deleteContactTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar el contacto?'**
  String get deleteContactTitle;

  /// No description provided for @deleteBody.
  ///
  /// In es, this message translates to:
  /// **'Se eliminará «{name}» de la bóveda. Esta acción no se puede deshacer.'**
  String deleteBody(String name);

  /// No description provided for @delete.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get delete;

  /// No description provided for @deleted.
  ///
  /// In es, this message translates to:
  /// **'Eliminado: «{name}».'**
  String deleted(String name);

  /// No description provided for @deleteFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo eliminar.'**
  String get deleteFailed;

  /// No description provided for @entryGone.
  ///
  /// In es, this message translates to:
  /// **'Ya no existe.'**
  String get entryGone;

  /// No description provided for @edit.
  ///
  /// In es, this message translates to:
  /// **'Editar'**
  String get edit;

  /// No description provided for @copyUsername.
  ///
  /// In es, this message translates to:
  /// **'Copiar usuario'**
  String get copyUsername;

  /// No description provided for @usernameCopied.
  ///
  /// In es, this message translates to:
  /// **'Usuario copiado'**
  String get usernameCopied;

  /// No description provided for @copyWholeContact.
  ///
  /// In es, this message translates to:
  /// **'Copiar contacto entero'**
  String get copyWholeContact;

  /// No description provided for @modifiedAt.
  ///
  /// In es, this message translates to:
  /// **'Modificada: {date}'**
  String modifiedAt(String date);

  /// No description provided for @mustConfirmWarning.
  ///
  /// In es, this message translates to:
  /// **'Debes confirmar que has leído el aviso.'**
  String get mustConfirmWarning;

  /// No description provided for @mustAcceptTerms.
  ///
  /// In es, this message translates to:
  /// **'Debes aceptar los Términos de uso.'**
  String get mustAcceptTerms;

  /// No description provided for @vaultAlreadyExists.
  ///
  /// In es, this message translates to:
  /// **'Ya existe una bóveda; no se ha sobrescrito.'**
  String get vaultAlreadyExists;

  /// No description provided for @createVaultFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo crear la bóveda. Inténtalo de nuevo.'**
  String get createVaultFailed;

  /// No description provided for @acceptTermsFirst.
  ///
  /// In es, this message translates to:
  /// **'Primero aceptá los Términos de uso.'**
  String get acceptTermsFirst;

  /// No description provided for @termsCheckbox.
  ///
  /// In es, this message translates to:
  /// **'Leí y acepto los Términos de uso.'**
  String get termsCheckbox;

  /// No description provided for @readTerms.
  ///
  /// In es, this message translates to:
  /// **'Leer los Términos de uso'**
  String get readTerms;

  /// No description provided for @welcome.
  ///
  /// In es, this message translates to:
  /// **'Bienvenido a Keyden'**
  String get welcome;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Tus cuentas se guardan cifradas solo en este teléfono.'**
  String get welcomeSubtitle;

  /// No description provided for @createNewVault.
  ///
  /// In es, this message translates to:
  /// **'Crear bóveda nueva'**
  String get createNewVault;

  /// No description provided for @recoverPasswords.
  ///
  /// In es, this message translates to:
  /// **'Recuperar mis contraseñas'**
  String get recoverPasswords;

  /// No description provided for @recoverHint.
  ///
  /// In es, this message translates to:
  /// **'Usá «Recuperar» si tenés una copia de seguridad en PDF (o impresa) de otro teléfono.'**
  String get recoverHint;

  /// No description provided for @chooseMasterPassword.
  ///
  /// In es, this message translates to:
  /// **'Elegí una contraseña maestra larga que puedas recordar; una frase de varias palabras es una buena opción.'**
  String get chooseMasterPassword;

  /// No description provided for @masterPasswordMin.
  ///
  /// In es, this message translates to:
  /// **'Mínimo {count} caracteres.'**
  String masterPasswordMin(int count);

  /// No description provided for @masterPasswordTooShort.
  ///
  /// In es, this message translates to:
  /// **'Usa al menos {count} caracteres.'**
  String masterPasswordTooShort(int count);

  /// No description provided for @repeatMasterPassword.
  ///
  /// In es, this message translates to:
  /// **'Repite la contraseña maestra'**
  String get repeatMasterPassword;

  /// No description provided for @passwordsDontMatch.
  ///
  /// In es, this message translates to:
  /// **'Las contraseñas no coinciden.'**
  String get passwordsDontMatch;

  /// No description provided for @understandNoRecovery.
  ///
  /// In es, this message translates to:
  /// **'Entiendo que si olvido la contraseña maestra o pierdo los datos del móvil no podré recuperar la bóveda.'**
  String get understandNoRecovery;

  /// No description provided for @protectingVault.
  ///
  /// In es, this message translates to:
  /// **'Protegiendo la bóveda…'**
  String get protectingVault;

  /// No description provided for @createVault.
  ///
  /// In es, this message translates to:
  /// **'Crear bóveda'**
  String get createVault;

  /// No description provided for @biometricInvalidated.
  ///
  /// In es, this message translates to:
  /// **'Cambiaron las huellas o el bloqueo de pantalla del teléfono y Android anuló la llave por seguridad. Escribí la contraseña maestra; después vas a poder volver a activar la huella.'**
  String get biometricInvalidated;

  /// No description provided for @biometricFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo usar la huella: {reason}'**
  String biometricFailed(String reason);

  /// No description provided for @vaultCorrupted.
  ///
  /// In es, this message translates to:
  /// **'El archivo de la bóveda está dañado o no es válido. No se ha modificado.'**
  String get vaultCorrupted;

  /// No description provided for @biometricOpenFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir la bóveda con la huella.'**
  String get biometricOpenFailed;

  /// No description provided for @typeMasterPassword.
  ///
  /// In es, this message translates to:
  /// **'Escribe la contraseña maestra.'**
  String get typeMasterPassword;

  /// No description provided for @wrongPassword.
  ///
  /// In es, this message translates to:
  /// **'Contraseña incorrecta o archivo alterado.'**
  String get wrongPassword;

  /// No description provided for @openFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir la bóveda.'**
  String get openFailed;

  /// No description provided for @vaultLocked.
  ///
  /// In es, this message translates to:
  /// **'La bóveda está bloqueada.'**
  String get vaultLocked;

  /// No description provided for @opening.
  ///
  /// In es, this message translates to:
  /// **'Abriendo…'**
  String get opening;

  /// No description provided for @unlock.
  ///
  /// In es, this message translates to:
  /// **'Desbloquear'**
  String get unlock;

  /// No description provided for @useBiometric.
  ///
  /// In es, this message translates to:
  /// **'Usar huella o patrón'**
  String get useBiometric;

  /// No description provided for @forgotMasterNoRecovery.
  ///
  /// In es, this message translates to:
  /// **'Si olvidas la contraseña maestra no hay forma de recuperar la bóveda.'**
  String get forgotMasterNoRecovery;

  /// No description provided for @biometricDisabled.
  ///
  /// In es, this message translates to:
  /// **'Desbloqueo con huella desactivado.'**
  String get biometricDisabled;

  /// No description provided for @unlockTimerTitle.
  ///
  /// In es, this message translates to:
  /// **'Cronómetro de desbloqueo'**
  String get unlockTimerTitle;

  /// No description provided for @settingSaveFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar el ajuste.'**
  String get settingSaveFailed;

  /// No description provided for @settings.
  ///
  /// In es, this message translates to:
  /// **'Ajustes'**
  String get settings;

  /// No description provided for @unlockSection.
  ///
  /// In es, this message translates to:
  /// **'Desbloqueo'**
  String get unlockSection;

  /// No description provided for @biometricSetting.
  ///
  /// In es, this message translates to:
  /// **'Huella o patrón del teléfono'**
  String get biometricSetting;

  /// No description provided for @checking.
  ///
  /// In es, this message translates to:
  /// **'Comprobando…'**
  String get checking;

  /// No description provided for @biometricSettingInfo.
  ///
  /// In es, this message translates to:
  /// **'Abrí la bóveda sin escribir la contraseña maestra. Si cambian las huellas del teléfono se pedirá la contraseña maestra.'**
  String get biometricSettingInfo;

  /// No description provided for @unlockTimerInfo.
  ///
  /// In es, this message translates to:
  /// **'{duration}. Al tocar el cronómetro de la pantalla principal, durante ese tiempo podés salir y volver sin huella ni contraseña.'**
  String unlockTimerInfo(String duration);

  /// No description provided for @backupsSection.
  ///
  /// In es, this message translates to:
  /// **'Copias de seguridad'**
  String get backupsSection;

  /// No description provided for @exportBackup.
  ///
  /// In es, this message translates to:
  /// **'Exportar copia de seguridad'**
  String get exportBackup;

  /// No description provided for @exportBackupInfo.
  ///
  /// In es, this message translates to:
  /// **'PDF con códigos QR cifrados con tu contraseña maestra. Imprimilo o guardalo fuera del teléfono para no perder tus cuentas.'**
  String get exportBackupInfo;

  /// No description provided for @importBackup.
  ///
  /// In es, this message translates to:
  /// **'Importar copia de seguridad'**
  String get importBackup;

  /// No description provided for @importBackupInfo.
  ///
  /// In es, this message translates to:
  /// **'Fusiona o reemplaza las cuentas con las de una copia (PDF, códigos QR o archivo .cassaforte anterior).'**
  String get importBackupInfo;

  /// No description provided for @securityInfo.
  ///
  /// In es, this message translates to:
  /// **'Seguridad y limitaciones'**
  String get securityInfo;

  /// No description provided for @biometricEnabled.
  ///
  /// In es, this message translates to:
  /// **'Desbloqueo con huella o patrón activado.'**
  String get biometricEnabled;

  /// No description provided for @biometricEnableFailedReason.
  ///
  /// In es, this message translates to:
  /// **'No se pudo activar: {reason}'**
  String biometricEnableFailedReason(String reason);

  /// No description provided for @biometricEnableFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo activar el desbloqueo con huella.'**
  String get biometricEnableFailed;

  /// No description provided for @biometricNotEnrolled.
  ///
  /// In es, this message translates to:
  /// **'Configurá una huella o un bloqueo de pantalla (patrón o PIN) en los ajustes del teléfono.'**
  String get biometricNotEnrolled;

  /// No description provided for @biometricUnsupported.
  ///
  /// In es, this message translates to:
  /// **'Este teléfono no es compatible (hace falta Android 11 o superior).'**
  String get biometricUnsupported;

  /// No description provided for @biometricCheckError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo comprobar la huella en este teléfono.'**
  String get biometricCheckError;

  /// No description provided for @offerBiometricTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Desbloquear con huella?'**
  String get offerBiometricTitle;

  /// No description provided for @offerBiometricBody.
  ///
  /// In es, this message translates to:
  /// **'Podés abrir Keyden con tu huella o con el patrón del teléfono. La contraseña maestra se seguirá pidiendo para las copias de seguridad y si cambian las huellas del teléfono.'**
  String get offerBiometricBody;

  /// No description provided for @notNow.
  ///
  /// In es, this message translates to:
  /// **'Ahora no'**
  String get notNow;

  /// No description provided for @turnOn.
  ///
  /// In es, this message translates to:
  /// **'Activar'**
  String get turnOn;

  /// No description provided for @usePassword.
  ///
  /// In es, this message translates to:
  /// **'Usar esta contraseña'**
  String get usePassword;

  /// No description provided for @chooseCharTypes.
  ///
  /// In es, this message translates to:
  /// **'Elige al menos un tipo de carácter'**
  String get chooseCharTypes;

  /// No description provided for @generateAnother.
  ///
  /// In es, this message translates to:
  /// **'Generar otra'**
  String get generateAnother;

  /// No description provided for @entropy.
  ///
  /// In es, this message translates to:
  /// **'Entropía aproximada: {bits} bits'**
  String entropy(int bits);

  /// No description provided for @length.
  ///
  /// In es, this message translates to:
  /// **'Longitud: {length}'**
  String length(int length);

  /// No description provided for @lowercase.
  ///
  /// In es, this message translates to:
  /// **'Minúsculas (a-z)'**
  String get lowercase;

  /// No description provided for @uppercase.
  ///
  /// In es, this message translates to:
  /// **'Mayúsculas (A-Z)'**
  String get uppercase;

  /// No description provided for @digits.
  ///
  /// In es, this message translates to:
  /// **'Números (0-9)'**
  String get digits;

  /// No description provided for @symbols.
  ///
  /// In es, this message translates to:
  /// **'Símbolos (!#\$%…)'**
  String get symbols;

  /// No description provided for @avoidAmbiguous.
  ///
  /// In es, this message translates to:
  /// **'Evitar caracteres ambiguos'**
  String get avoidAmbiguous;

  /// No description provided for @avoidAmbiguousInfo.
  ///
  /// In es, this message translates to:
  /// **'Excluye O, 0, o, I, l, 1 y |'**
  String get avoidAmbiguousInfo;

  /// No description provided for @termsVersion.
  ///
  /// In es, this message translates to:
  /// **'Versión {version} · {date}'**
  String termsVersion(String date, String version);

  /// No description provided for @howProtected.
  ///
  /// In es, this message translates to:
  /// **'Cómo se protege'**
  String get howProtected;

  /// No description provided for @secEncryption.
  ///
  /// In es, this message translates to:
  /// **'Todo el contenido (nombres, usuarios, contraseñas, tarjetas, contactos y notas) se cifra con AES-256-GCM.'**
  String get secEncryption;

  /// No description provided for @secKdf.
  ///
  /// In es, this message translates to:
  /// **'La clave se deriva de tu contraseña maestra con Argon2id ({memory} MiB, {iterations} pasadas, {lanes} carriles) y una sal aleatoria.'**
  String secKdf(int memory, int iterations, int lanes);

  /// No description provided for @secNoStore.
  ///
  /// In es, this message translates to:
  /// **'La contraseña maestra nunca se guarda, y la clave nunca se guarda sin cifrar.'**
  String get secNoStore;

  /// No description provided for @secLocal.
  ///
  /// In es, this message translates to:
  /// **'Los datos solo están en este teléfono: sin cuentas, servidores, sincronización ni permiso de Internet.'**
  String get secLocal;

  /// No description provided for @secAutoLock.
  ///
  /// In es, this message translates to:
  /// **'Se bloquea al salir de la aplicación y tras {minutes} minutos sin actividad.'**
  String secAutoLock(int minutes);

  /// No description provided for @secScreenshots.
  ///
  /// In es, this message translates to:
  /// **'Se impiden capturas de pantalla y los datos se excluyen de las copias de seguridad de Android.'**
  String get secScreenshots;

  /// No description provided for @secBiometricKey.
  ///
  /// In es, this message translates to:
  /// **'Con la huella activada, la clave de la bóveda se guarda cifrada por una llave del chip seguro del teléfono que no se puede extraer y que exige huella o bloqueo de pantalla en cada uso.'**
  String get secBiometricKey;

  /// No description provided for @secPdf.
  ///
  /// In es, this message translates to:
  /// **'La copia de seguridad en PDF solo contiene códigos QR cifrados (AES-256-GCM con una clave Argon2id de tu contraseña maestra y una sal propia). No muestra ningún dato de tus cuentas.'**
  String get secPdf;

  /// No description provided for @secCamera.
  ///
  /// In es, this message translates to:
  /// **'La cámara solo se usa para escanear los códigos de una copia y se pide en ese momento.'**
  String get secCamera;

  /// No description provided for @limitations.
  ///
  /// In es, this message translates to:
  /// **'Limitaciones'**
  String get limitations;

  /// No description provided for @limNoRecovery.
  ///
  /// In es, this message translates to:
  /// **'No hay recuperación: sin la contraseña maestra la bóveda no se puede abrir.'**
  String get limNoRecovery;

  /// No description provided for @limUninstall.
  ///
  /// In es, this message translates to:
  /// **'Desinstalar la aplicación o borrar sus datos elimina la bóveda. Exportá la copia en PDF para no perderla.'**
  String get limUninstall;

  /// No description provided for @limMemory.
  ///
  /// In es, this message translates to:
  /// **'Mientras está desbloqueada, los datos descifrados están en la memoria del teléfono. Un móvil con malware o con root puede leerlos.'**
  String get limMemory;

  /// No description provided for @limClipboard.
  ///
  /// In es, this message translates to:
  /// **'Al copiar, otras aplicaciones o el teclado podrían leer el portapapeles. Se intenta borrar a los 2 minutos, pero si la aplicación está en segundo plano Android puede impedirlo hasta que vuelvas.'**
  String get limClipboard;

  /// No description provided for @limWeakPassword.
  ///
  /// In es, this message translates to:
  /// **'Una contraseña maestra débil puede adivinarse si alguien obtiene el archivo cifrado.'**
  String get limWeakPassword;

  /// No description provided for @limBackupPassword.
  ///
  /// In es, this message translates to:
  /// **'Una copia exportada (el PDF o la hoja impresa) es tan segura como tu contraseña maestra: quien la consiga puede intentar adivinarla sin límite. Nunca la escribas en la misma hoja.'**
  String get limBackupPassword;

  /// No description provided for @limBackupStale.
  ///
  /// In es, this message translates to:
  /// **'La copia no se actualiza sola: volvé a exportarla cuando cambies tus cuentas. Pide la contraseña maestra que tenías al hacerla.'**
  String get limBackupStale;

  /// No description provided for @limBiometricPin.
  ///
  /// In es, this message translates to:
  /// **'Con la huella activada, quien conozca el patrón o PIN del teléfono también puede abrir Keyden.'**
  String get limBiometricPin;

  /// No description provided for @limTimer.
  ///
  /// In es, this message translates to:
  /// **'Mientras corre el cronómetro de desbloqueo, quien tenga tu teléfono desbloqueado puede abrir Keyden sin huella ni contraseña. Al terminar vuelve el bloqueo normal; si Android cierra la app antes, se pide desbloquear igual.'**
  String get limTimer;

  /// No description provided for @limKeyRevoked.
  ///
  /// In es, this message translates to:
  /// **'Si cambian las huellas o el bloqueo de pantalla, Android anula la llave y hay que usar la contraseña maestra.'**
  String get limKeyRevoked;

  /// No description provided for @limDrafts.
  ///
  /// In es, this message translates to:
  /// **'Lo que estés escribiendo en un formulario se conserva en memoria mientras la bóveda está bloqueada, para que no lo pierdas al volver.'**
  String get limDrafts;

  /// No description provided for @exportWarning.
  ///
  /// In es, this message translates to:
  /// **'Se va a crear un PDF con códigos QR que contienen todas tus cuentas, cifradas con tu contraseña maestra actual.\n\n• Guardalo fuera del teléfono o imprimilo y conservalo en un lugar seguro: si perdés el teléfono, es la única forma de recuperar tus cuentas.\n• Para restaurarlo vas a necesitar la contraseña maestra que tenés hoy, aunque después la cambies.\n• Nunca escribas la contraseña maestra en la misma hoja.\n• La copia no se actualiza sola: volvé a exportarla cuando agregues o cambies cuentas.'**
  String get exportWarning;

  /// No description provided for @continueLabel.
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get continueLabel;

  /// No description provided for @confirmMasterPassword.
  ///
  /// In es, this message translates to:
  /// **'Confirmá tu contraseña maestra'**
  String get confirmMasterPassword;

  /// No description provided for @backupEncryptedWith.
  ///
  /// In es, this message translates to:
  /// **'La copia se cifra con esta contraseña.'**
  String get backupEncryptedWith;

  /// No description provided for @createBackup.
  ///
  /// In es, this message translates to:
  /// **'Crear copia'**
  String get createBackup;

  /// No description provided for @generatingBackup.
  ///
  /// In es, this message translates to:
  /// **'Generando la copia cifrada…'**
  String get generatingBackup;

  /// No description provided for @wrongPasswordShort.
  ///
  /// In es, this message translates to:
  /// **'Contraseña incorrecta.'**
  String get wrongPasswordShort;

  /// No description provided for @backupFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo crear la copia.'**
  String get backupFailed;

  /// No description provided for @pdfSaved.
  ///
  /// In es, this message translates to:
  /// **'PDF guardado.'**
  String get pdfSaved;

  /// No description provided for @pdfSaveFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar el PDF.'**
  String get pdfSaveFailed;

  /// No description provided for @actionFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo completar.'**
  String get actionFailed;

  /// No description provided for @backupTitle.
  ///
  /// In es, this message translates to:
  /// **'Copia de seguridad'**
  String get backupTitle;

  /// No description provided for @backupReady.
  ///
  /// In es, this message translates to:
  /// **'Copia lista'**
  String get backupReady;

  /// No description provided for @backupSummary.
  ///
  /// In es, this message translates to:
  /// **'{codes} código(s) QR en {pages} hoja(s) · Copia {id}'**
  String backupSummary(int codes, int pages, String id);

  /// No description provided for @backupKeepSafe.
  ///
  /// In es, this message translates to:
  /// **'Guardá el PDF fuera del teléfono (en tu computadora, un pendrive o la nube) o imprimilo. Sin esta copia y sin tu contraseña maestra no vas a poder recuperar tus cuentas en otro teléfono.'**
  String get backupKeepSafe;

  /// No description provided for @savePdf.
  ///
  /// In es, this message translates to:
  /// **'Guardar PDF'**
  String get savePdf;

  /// No description provided for @print.
  ///
  /// In es, this message translates to:
  /// **'Imprimir'**
  String get print;

  /// No description provided for @share.
  ///
  /// In es, this message translates to:
  /// **'Compartir'**
  String get share;

  /// No description provided for @done.
  ///
  /// In es, this message translates to:
  /// **'Listo'**
  String get done;

  /// No description provided for @pdfPageHeader.
  ///
  /// In es, this message translates to:
  /// **'Keyden - Copia {id} - Hoja {page} de {pages}'**
  String pdfPageHeader(String id, int page, int pages);

  /// No description provided for @backupFilePrefix.
  ///
  /// In es, this message translates to:
  /// **'keyden-copia'**
  String get backupFilePrefix;

  /// No description provided for @scanHint.
  ///
  /// In es, this message translates to:
  /// **'Apuntá a un código por vez y acercate hasta que ocupe casi toda la imagen.'**
  String get scanHint;

  /// No description provided for @codeRead.
  ///
  /// In es, this message translates to:
  /// **'Código leído.'**
  String get codeRead;

  /// No description provided for @codeDuplicate.
  ///
  /// In es, this message translates to:
  /// **'Ese código ya estaba leído.'**
  String get codeDuplicate;

  /// No description provided for @codeOtherCopy.
  ///
  /// In es, this message translates to:
  /// **'Ese código es de otra copia (no coincide con la copia {id}…).'**
  String codeOtherCopy(String id);

  /// No description provided for @codeInvalid.
  ///
  /// In es, this message translates to:
  /// **'No es un código de Keyden o no se leyó bien.'**
  String get codeInvalid;

  /// No description provided for @codeConflict.
  ///
  /// In es, this message translates to:
  /// **'Ese código no coincide con uno ya leído: la copia puede estar alterada.'**
  String get codeConflict;

  /// No description provided for @scanRestarted.
  ///
  /// In es, this message translates to:
  /// **'Empezamos de nuevo: escaneá cualquier código.'**
  String get scanRestarted;

  /// No description provided for @scanQrCodes.
  ///
  /// In es, this message translates to:
  /// **'Escanear códigos QR'**
  String get scanQrCodes;

  /// No description provided for @retry.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get retry;

  /// No description provided for @scanAnyCode.
  ///
  /// In es, this message translates to:
  /// **'Escaneá cualquier código de la copia'**
  String get scanAnyCode;

  /// No description provided for @codesScanned.
  ///
  /// In es, this message translates to:
  /// **'{received} de {total} códigos escaneados'**
  String codesScanned(int received, int total);

  /// No description provided for @missingList.
  ///
  /// In es, this message translates to:
  /// **'Faltan: {list}'**
  String missingList(String list);

  /// No description provided for @startOver.
  ///
  /// In es, this message translates to:
  /// **'Empezar de nuevo'**
  String get startOver;

  /// No description provided for @cameraNoAccess.
  ///
  /// In es, this message translates to:
  /// **'No se pudo acceder a la cámara.'**
  String get cameraNoAccess;

  /// No description provided for @cameraNone.
  ///
  /// In es, this message translates to:
  /// **'Este teléfono no tiene cámara.'**
  String get cameraNone;

  /// No description provided for @cameraPermissionDenied.
  ///
  /// In es, this message translates to:
  /// **'Keyden no tiene permiso para usar la cámara. Podés activarlo en Ajustes del teléfono › Aplicaciones › Keyden › Permisos, o elegir el archivo PDF.'**
  String get cameraPermissionDenied;

  /// No description provided for @cameraOpenFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir la cámara.'**
  String get cameraOpenFailed;

  /// No description provided for @errTooLarge.
  ///
  /// In es, this message translates to:
  /// **'La copia es demasiado grande'**
  String get errTooLarge;

  /// No description provided for @errInvalidContent.
  ///
  /// In es, this message translates to:
  /// **'El contenido de la copia no es válido'**
  String get errInvalidContent;

  /// No description provided for @errInvalidSize.
  ///
  /// In es, this message translates to:
  /// **'Tamaño de copia no válido'**
  String get errInvalidSize;

  /// No description provided for @errNotKeyden.
  ///
  /// In es, this message translates to:
  /// **'No es una copia de Keyden'**
  String get errNotKeyden;

  /// No description provided for @errUnsupportedVersion.
  ///
  /// In es, this message translates to:
  /// **'Versión de copia no compatible'**
  String get errUnsupportedVersion;

  /// No description provided for @errInvalidParams.
  ///
  /// In es, this message translates to:
  /// **'Parámetros de cifrado no válidos'**
  String get errInvalidParams;

  /// No description provided for @errBadCompression.
  ///
  /// In es, this message translates to:
  /// **'Datos comprimidos no válidos'**
  String get errBadCompression;

  /// No description provided for @errDecompressedTooLarge.
  ///
  /// In es, this message translates to:
  /// **'Los datos descomprimidos superan el límite'**
  String get errDecompressedTooLarge;

  /// No description provided for @errNotPdf.
  ///
  /// In es, this message translates to:
  /// **'El archivo no es un PDF válido'**
  String get errNotPdf;

  /// No description provided for @errPdfUnreadable.
  ///
  /// In es, this message translates to:
  /// **'No se pudo leer el PDF'**
  String get errPdfUnreadable;

  /// No description provided for @errPdfNoPages.
  ///
  /// In es, this message translates to:
  /// **'El PDF no tiene páginas'**
  String get errPdfNoPages;

  /// No description provided for @errPdfNoCodes.
  ///
  /// In es, this message translates to:
  /// **'El PDF no contiene códigos de una copia de Keyden'**
  String get errPdfNoCodes;

  /// No description provided for @errPdfForeignCodes.
  ///
  /// In es, this message translates to:
  /// **'Los códigos del PDF no son de esta copia o están dañados'**
  String get errPdfForeignCodes;

  /// No description provided for @errMissingCodes.
  ///
  /// In es, this message translates to:
  /// **'Faltan códigos: {list}'**
  String errMissingCodes(String list);

  /// No description provided for @errDamagedCodes.
  ///
  /// In es, this message translates to:
  /// **'Los códigos están dañados o mezclados con otra copia'**
  String get errDamagedCodes;

  /// No description provided for @fileReadFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo leer el archivo.'**
  String get fileReadFailed;

  /// No description provided for @notPdfOrBackup.
  ///
  /// In es, this message translates to:
  /// **'El archivo no es un PDF ni una copia de Keyden válida.'**
  String get notPdfOrBackup;

  /// No description provided for @readingPdf.
  ///
  /// In es, this message translates to:
  /// **'Leyendo el PDF…'**
  String get readingPdf;

  /// No description provided for @pdfProgress.
  ///
  /// In es, this message translates to:
  /// **'Hoja {page} leída · {received} de {total} códigos'**
  String pdfProgress(int page, int received, String total);

  /// No description provided for @missingCodesScan.
  ///
  /// In es, this message translates to:
  /// **'Faltan {count} códigos de la copia. Podés escanearlos con la cámara.'**
  String missingCodesScan(int count);

  /// No description provided for @readBackupAgain.
  ///
  /// In es, this message translates to:
  /// **'{error}. Volvé a leer la copia.'**
  String readBackupAgain(String error);

  /// No description provided for @enterBackupPassword.
  ///
  /// In es, this message translates to:
  /// **'Escribí la contraseña maestra que tenías cuando hiciste la copia.'**
  String get enterBackupPassword;

  /// No description provided for @recover.
  ///
  /// In es, this message translates to:
  /// **'Recuperar'**
  String get recover;

  /// No description provided for @decryptingBackup.
  ///
  /// In es, this message translates to:
  /// **'Descifrando la copia…'**
  String get decryptingBackup;

  /// No description provided for @wrongBackupPassword.
  ///
  /// In es, this message translates to:
  /// **'Contraseña incorrecta (o la copia está alterada). Probá de nuevo.'**
  String get wrongBackupPassword;

  /// No description provided for @savingAccounts.
  ///
  /// In es, this message translates to:
  /// **'Guardando tus cuentas en este teléfono…'**
  String get savingAccounts;

  /// No description provided for @vaultExistsNoOverwrite.
  ///
  /// In es, this message translates to:
  /// **'Ya existe una bóveda; no se sobrescribe.'**
  String get vaultExistsNoOverwrite;

  /// No description provided for @restoreSaveFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar la bóveda. No se modificó nada; probá de nuevo.'**
  String get restoreSaveFailed;

  /// No description provided for @importBackupTitle.
  ///
  /// In es, this message translates to:
  /// **'Importar copia'**
  String get importBackupTitle;

  /// No description provided for @importChoice.
  ///
  /// In es, this message translates to:
  /// **'La copia tiene {count} cuenta(s).\n\n• Fusionar: añade las que faltan y actualiza las que en la copia son más recientes.\n• Reemplazar: borra las cuentas actuales y deja solo las de la copia.\n\nTu contraseña maestra actual no cambia.'**
  String importChoice(int count);

  /// No description provided for @replace.
  ///
  /// In es, this message translates to:
  /// **'Reemplazar'**
  String get replace;

  /// No description provided for @merge.
  ///
  /// In es, this message translates to:
  /// **'Fusionar'**
  String get merge;

  /// No description provided for @vaultReplaced.
  ///
  /// In es, this message translates to:
  /// **'Bóveda reemplazada: {count} cuenta(s).'**
  String vaultReplaced(int count);

  /// No description provided for @importedSummary.
  ///
  /// In es, this message translates to:
  /// **'Importadas {added} nueva(s) y {updated} actualizada(s).'**
  String importedSummary(int added, int updated);

  /// No description provided for @importFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo importar. No se modificó nada.'**
  String get importFailed;

  /// No description provided for @legacyBackupPrompt.
  ///
  /// In es, this message translates to:
  /// **'Este archivo es una copia de una versión anterior. Escribí la contraseña maestra con la que se hizo.'**
  String get legacyBackupPrompt;

  /// No description provided for @openBackup.
  ///
  /// In es, this message translates to:
  /// **'Abrir copia'**
  String get openBackup;

  /// No description provided for @open.
  ///
  /// In es, this message translates to:
  /// **'Abrir'**
  String get open;

  /// No description provided for @wrongPasswordRetry.
  ///
  /// In es, this message translates to:
  /// **'Contraseña incorrecta o archivo alterado. Probá de nuevo.'**
  String get wrongPasswordRetry;

  /// No description provided for @recoveryIntro.
  ///
  /// In es, this message translates to:
  /// **'Usá la copia de seguridad en PDF que exportaste con Keyden (o la hoja impresa) y la contraseña maestra que tenías al hacerla.'**
  String get recoveryIntro;

  /// No description provided for @scanQrInfo.
  ///
  /// In es, this message translates to:
  /// **'Con la cámara, desde la hoja impresa o desde otra pantalla. En cualquier orden.'**
  String get scanQrInfo;

  /// No description provided for @choosePdf.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar archivo PDF'**
  String get choosePdf;

  /// No description provided for @choosePdfInfo.
  ///
  /// In es, this message translates to:
  /// **'El PDF de la copia. También acepta archivos .cassaforte de versiones anteriores.'**
  String get choosePdfInfo;

  /// No description provided for @codesRead.
  ///
  /// In es, this message translates to:
  /// **'{received} de {total} códigos leídos'**
  String codesRead(int received, int total);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
