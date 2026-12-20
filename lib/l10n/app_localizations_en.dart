// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Keyden';

  @override
  String get restoreDoneTitle => 'Restore complete';

  @override
  String restoreDoneBody(int count) {
    return '$count item(s) were recovered. Your master password is the one you used to open the backup.';
  }

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Cancel';

  @override
  String get biometricChangedReenable =>
      'Your phone\'s fingerprints or screen lock changed: confirm to turn fingerprint unlock back on.';

  @override
  String get termsTitle => 'Terms of Use';

  @override
  String get termsAcceptPrompt =>
      'To keep using Keyden, read and accept the Terms of Use. The app is free and provided \"as is\", and you are responsible for the security of your phone, your master password and your backups.';

  @override
  String get termsRead => 'Read';

  @override
  String get termsDecline => 'I don\'t accept';

  @override
  String get termsAccept => 'I accept';

  @override
  String get saved => 'Saved.';

  @override
  String get copyPassword => 'Copy password';

  @override
  String get passwordCopied => 'Password copied';

  @override
  String get passwordGenerator => 'Password generator';

  @override
  String get settingsAndBackups => 'Settings and backups';

  @override
  String get lockNow => 'Lock';

  @override
  String get add => 'Add';

  @override
  String get search => 'Search';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get emptyVault =>
      'Nothing saved yet.\nTap \"Add\" to save a login, a card or a contact.';

  @override
  String get noSearchResults => 'Nothing matches your search.';

  @override
  String get copyCardNumber => 'Copy card number';

  @override
  String get cardNumberCopied => 'Card number copied';

  @override
  String get copyContact => 'Copy contact';

  @override
  String get contactCopied => 'Contact copied';

  @override
  String get timerStopped => 'Normal locking is back.';

  @override
  String timerStarted(String duration) {
    return 'Unlocked for $duration: you can leave and come back without fingerprint or password.';
  }

  @override
  String timerStart(String duration) {
    return 'Unlock for $duration';
  }

  @override
  String timerRunning(String left) {
    return 'Unlocked: $left left. Tap to go back to normal locking.';
  }

  @override
  String minutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String get hidePassword => 'Hide password';

  @override
  String get showPassword => 'Show password';

  @override
  String get recoveryWarning =>
      'Keyden doesn\'t store your master password and has no cloud backups. If you forget it, or if the phone\'s data is lost (uninstalling the app, clearing its data, resetting or losing the phone), there will be no way to recover your passwords.';

  @override
  String copiedWillClear(String what, String when) {
    return '$what. It will be cleared from the clipboard in $when unless you copy something else.';
  }

  @override
  String get masterPassword => 'Master password';

  @override
  String get typeLogin => 'Login';

  @override
  String get typeCard => 'Card';

  @override
  String get typeContact => 'Contact';

  @override
  String get fieldCardNumber => 'Card number';

  @override
  String get fieldExpiry => 'Expiration';

  @override
  String get fieldExpiryHint => 'MM/YY';

  @override
  String get fieldHolder => 'Cardholder name';

  @override
  String get fieldCvv => 'Security code';

  @override
  String get fieldCvvHint => 'The 3 or 4 digits on the back';

  @override
  String get fieldPhone => 'Phone';

  @override
  String get fieldEmail => 'Email';

  @override
  String get fieldAddress => 'Address';

  @override
  String get fieldUsername => 'Username';

  @override
  String get fieldPassword => 'Password';

  @override
  String get fieldName => 'Name';

  @override
  String get fieldWebsite => 'Website';

  @override
  String get fieldNotes => 'Notes';

  @override
  String removeFieldTitle(String field) {
    return 'Remove \"$field\"?';
  }

  @override
  String get removeFieldBody => 'What you typed in this field will be deleted.';

  @override
  String get remove => 'Remove';

  @override
  String movedToExtraFields(int count, String fields, String type) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'were',
      one: 'was',
    );
    return '$type: $fields $_temp0 moved to extra fields.';
  }

  @override
  String get saveFailed => 'Couldn\'t save. Nothing was lost.';

  @override
  String hideField(String field) {
    return 'Hide $field';
  }

  @override
  String showField(String field) {
    return 'Show $field';
  }

  @override
  String removeField(String field) {
    return 'Remove $field';
  }

  @override
  String copyField(String field) {
    return 'Copy $field';
  }

  @override
  String fieldCopied(String field) {
    return '$field: copied';
  }

  @override
  String get enterCardNumber => 'Enter the card number.';

  @override
  String get fieldRequired => 'Fill in this field.';

  @override
  String get onlyDigits => 'Numbers only.';

  @override
  String get expiryFormat => 'Write it as MM/YY (for example, 08/29).';

  @override
  String get newLogin => 'New login';

  @override
  String get newCard => 'New card';

  @override
  String get newContact => 'New contact';

  @override
  String get editLogin => 'Edit login';

  @override
  String get editCard => 'Edit card';

  @override
  String get editContact => 'Edit contact';

  @override
  String get save => 'Save';

  @override
  String get saving => 'Saving…';

  @override
  String get entryType => 'Type';

  @override
  String get nameRequiredLabel => 'Name *';

  @override
  String get nameHintLogin => 'For example: Bank, Email, Netflix…';

  @override
  String get nameHintCard => 'For example: Visa Chase';

  @override
  String get enterName => 'Enter a name.';

  @override
  String get passwordRequiredLabel => 'Password *';

  @override
  String get enterPassword => 'Enter the password.';

  @override
  String get addField => 'Add field';

  @override
  String get generatePassword => 'Generate password';

  @override
  String get enterFieldName => 'Type a name.';

  @override
  String get newField => 'New field';

  @override
  String get fieldNameLabel => 'Field name';

  @override
  String get fieldNameHint => 'E.g.: PIN, Customer number';

  @override
  String get hideLikePassword => 'Hide it like a password';

  @override
  String get deleteLoginTitle => 'Delete this login?';

  @override
  String get deleteCardTitle => 'Delete this card?';

  @override
  String get deleteContactTitle => 'Delete this contact?';

  @override
  String deleteBody(String name) {
    return '\"$name\" will be deleted from the vault. This can\'t be undone.';
  }

  @override
  String get delete => 'Delete';

  @override
  String deleted(String name) {
    return 'Deleted: \"$name\".';
  }

  @override
  String get deleteFailed => 'Couldn\'t delete.';

  @override
  String get entryGone => 'It no longer exists.';

  @override
  String get edit => 'Edit';

  @override
  String get copyUsername => 'Copy username';

  @override
  String get usernameCopied => 'Username copied';

  @override
  String get copyWholeContact => 'Copy whole contact';

  @override
  String modifiedAt(String date) {
    return 'Modified: $date';
  }

  @override
  String get mustConfirmWarning =>
      'You must confirm that you\'ve read the warning.';

  @override
  String get mustAcceptTerms => 'You must accept the Terms of Use.';

  @override
  String get vaultAlreadyExists =>
      'A vault already exists; it was not overwritten.';

  @override
  String get createVaultFailed => 'Couldn\'t create the vault. Try again.';

  @override
  String get acceptTermsFirst => 'Accept the Terms of Use first.';

  @override
  String get termsCheckbox => 'I have read and accept the Terms of Use.';

  @override
  String get readTerms => 'Read the Terms of Use';

  @override
  String get welcome => 'Welcome to Keyden';

  @override
  String get welcomeSubtitle =>
      'Your accounts are stored encrypted, only on this phone.';

  @override
  String get createNewVault => 'Create a new vault';

  @override
  String get recoverPasswords => 'Recover my passwords';

  @override
  String get recoverHint =>
      'Use \"Recover\" if you have a PDF (or printed) backup from another phone.';

  @override
  String get chooseMasterPassword =>
      'Choose a long master password you can remember; a phrase of several words is a good option.';

  @override
  String masterPasswordMin(int count) {
    return 'At least $count characters.';
  }

  @override
  String masterPasswordTooShort(int count) {
    return 'Use at least $count characters.';
  }

  @override
  String get repeatMasterPassword => 'Repeat the master password';

  @override
  String get passwordsDontMatch => 'The passwords don\'t match.';

  @override
  String get understandNoRecovery =>
      'I understand that if I forget the master password or lose the phone\'s data, I won\'t be able to recover the vault.';

  @override
  String get protectingVault => 'Protecting the vault…';

  @override
  String get createVault => 'Create vault';

  @override
  String get biometricInvalidated =>
      'Your phone\'s fingerprints or screen lock changed and Android revoked the key for security. Type your master password; afterwards you can turn fingerprint unlock back on.';

  @override
  String biometricFailed(String reason) {
    return 'Couldn\'t use the fingerprint: $reason';
  }

  @override
  String get vaultCorrupted =>
      'The vault file is damaged or not valid. It has not been changed.';

  @override
  String get biometricOpenFailed =>
      'Couldn\'t open the vault with the fingerprint.';

  @override
  String get typeMasterPassword => 'Type the master password.';

  @override
  String get wrongPassword => 'Wrong password or tampered file.';

  @override
  String get openFailed => 'Couldn\'t open the vault.';

  @override
  String get vaultLocked => 'The vault is locked.';

  @override
  String get opening => 'Opening…';

  @override
  String get unlock => 'Unlock';

  @override
  String get useBiometric => 'Use fingerprint or pattern';

  @override
  String get forgotMasterNoRecovery =>
      'If you forget the master password there is no way to recover the vault.';

  @override
  String get biometricDisabled => 'Fingerprint unlock turned off.';

  @override
  String get unlockTimerTitle => 'Unlock timer';

  @override
  String get settingSaveFailed => 'Couldn\'t save the setting.';

  @override
  String get settings => 'Settings';

  @override
  String get unlockSection => 'Unlocking';

  @override
  String get biometricSetting => 'Phone fingerprint or pattern';

  @override
  String get checking => 'Checking…';

  @override
  String get biometricSettingInfo =>
      'Open the vault without typing the master password. If the phone\'s fingerprints change, the master password will be required.';

  @override
  String unlockTimerInfo(String duration) {
    return '$duration. When you tap the timer on the main screen, during that time you can leave and come back without fingerprint or password.';
  }

  @override
  String get backupsSection => 'Backups';

  @override
  String get exportBackup => 'Export backup';

  @override
  String get exportBackupInfo =>
      'A PDF with QR codes encrypted with your master password. Print it or keep it off the phone so you don\'t lose your accounts.';

  @override
  String get importBackup => 'Import backup';

  @override
  String get importBackupInfo =>
      'Merges or replaces your accounts with those from a backup (PDF, QR codes or an older .cassaforte file).';

  @override
  String get securityInfo => 'Security and limitations';

  @override
  String get biometricEnabled => 'Fingerprint or pattern unlock turned on.';

  @override
  String biometricEnableFailedReason(String reason) {
    return 'Couldn\'t turn it on: $reason';
  }

  @override
  String get biometricEnableFailed => 'Couldn\'t turn on fingerprint unlock.';

  @override
  String get biometricNotEnrolled =>
      'Set up a fingerprint or a screen lock (pattern or PIN) in the phone\'s settings.';

  @override
  String get biometricUnsupported =>
      'This phone isn\'t supported (Android 11 or later is required).';

  @override
  String get biometricCheckError =>
      'Couldn\'t check fingerprint support on this phone.';

  @override
  String get offerBiometricTitle => 'Unlock with fingerprint?';

  @override
  String get offerBiometricBody =>
      'You can open Keyden with your fingerprint or your phone\'s pattern. The master password will still be required for backups and if the phone\'s fingerprints change.';

  @override
  String get notNow => 'Not now';

  @override
  String get turnOn => 'Turn on';

  @override
  String get usePassword => 'Use this password';

  @override
  String get chooseCharTypes => 'Choose at least one character type';

  @override
  String get generateAnother => 'Generate another';

  @override
  String entropy(int bits) {
    return 'Approximate entropy: $bits bits';
  }

  @override
  String length(int length) {
    return 'Length: $length';
  }

  @override
  String get lowercase => 'Lowercase (a-z)';

  @override
  String get uppercase => 'Uppercase (A-Z)';

  @override
  String get digits => 'Numbers (0-9)';

  @override
  String get symbols => 'Symbols (!#\$%…)';

  @override
  String get avoidAmbiguous => 'Avoid ambiguous characters';

  @override
  String get avoidAmbiguousInfo => 'Excludes O, 0, o, I, l, 1 and |';

  @override
  String termsVersion(String date, String version) {
    return 'Version $version · $date';
  }

  @override
  String get howProtected => 'How it\'s protected';

  @override
  String get secEncryption =>
      'All content (names, usernames, passwords, cards, contacts and notes) is encrypted with AES-256-GCM.';

  @override
  String secKdf(int memory, int iterations, int lanes) {
    return 'The key is derived from your master password with Argon2id ($memory MiB, $iterations passes, $lanes lanes) and a random salt.';
  }

  @override
  String get secNoStore =>
      'The master password is never stored, and the key is never stored unencrypted.';

  @override
  String get secLocal =>
      'The data is only on this phone: no accounts, servers, sync or Internet permission.';

  @override
  String secAutoLock(int minutes) {
    return 'It locks when you leave the app and after $minutes minutes of inactivity.';
  }

  @override
  String get secScreenshots =>
      'Screenshots are blocked and the data is excluded from Android backups.';

  @override
  String get secBiometricKey =>
      'With fingerprint unlock on, the vault key is stored encrypted by a key in the phone\'s secure chip that can\'t be extracted and requires the fingerprint or screen lock every time it\'s used.';

  @override
  String get secPdf =>
      'The PDF backup only contains encrypted QR codes (AES-256-GCM with an Argon2id key from your master password and its own salt). It shows none of your account data.';

  @override
  String get secCamera =>
      'The camera is only used to scan a backup\'s codes, and permission is requested at that moment.';

  @override
  String get limitations => 'Limitations';

  @override
  String get limNoRecovery =>
      'There is no recovery: without the master password the vault can\'t be opened.';

  @override
  String get limUninstall =>
      'Uninstalling the app or clearing its data deletes the vault. Export the PDF backup so you don\'t lose it.';

  @override
  String get limMemory =>
      'While it\'s unlocked, the decrypted data is in the phone\'s memory. A phone with malware or root access can read it.';

  @override
  String get limClipboard =>
      'When you copy, other apps or the keyboard could read the clipboard. Keyden tries to clear it after 2 minutes, but if the app is in the background Android may prevent that until you come back.';

  @override
  String get limWeakPassword =>
      'A weak master password can be guessed if someone gets the encrypted file.';

  @override
  String get limBackupPassword =>
      'An exported backup (the PDF or the printed sheet) is only as secure as your master password: whoever gets it can try to guess it without limit. Never write it on the same sheet.';

  @override
  String get limBackupStale =>
      'The backup doesn\'t update itself: export it again when your accounts change. It asks for the master password you had when you made it.';

  @override
  String get limBiometricPin =>
      'With fingerprint unlock on, anyone who knows the phone\'s pattern or PIN can also open Keyden.';

  @override
  String get limTimer =>
      'While the unlock timer is running, anyone with your unlocked phone can open Keyden without fingerprint or password. When it ends, normal locking is back; if Android closes the app earlier, unlocking is required anyway.';

  @override
  String get limKeyRevoked =>
      'If the fingerprints or the screen lock change, Android revokes the key and the master password is needed.';

  @override
  String get limDrafts =>
      'What you\'re typing in a form is kept in memory while the vault is locked, so you don\'t lose it when you come back.';

  @override
  String get exportWarning =>
      'A PDF will be created with QR codes containing all your accounts, encrypted with your current master password.\n\n• Keep it off the phone, or print it and store it somewhere safe: if you lose the phone, it\'s the only way to recover your accounts.\n• To restore it you\'ll need the master password you have today, even if you change it later.\n• Never write the master password on the same sheet.\n• The backup doesn\'t update itself: export it again when you add or change accounts.';

  @override
  String get continueLabel => 'Continue';

  @override
  String get confirmMasterPassword => 'Confirm your master password';

  @override
  String get backupEncryptedWith =>
      'The backup is encrypted with this password.';

  @override
  String get createBackup => 'Create backup';

  @override
  String get generatingBackup => 'Generating the encrypted backup…';

  @override
  String get wrongPasswordShort => 'Wrong password.';

  @override
  String get backupFailed => 'Couldn\'t create the backup.';

  @override
  String get pdfSaved => 'PDF saved.';

  @override
  String get pdfSaveFailed => 'Couldn\'t save the PDF.';

  @override
  String get actionFailed => 'Couldn\'t complete it.';

  @override
  String get backupTitle => 'Backup';

  @override
  String get backupReady => 'Backup ready';

  @override
  String backupSummary(int codes, int pages, String id) {
    return '$codes QR code(s) on $pages sheet(s) · Backup $id';
  }

  @override
  String get backupKeepSafe =>
      'Keep the PDF off the phone (on your computer, a USB drive or the cloud) or print it. Without this backup and your master password you won\'t be able to recover your accounts on another phone.';

  @override
  String get savePdf => 'Save PDF';

  @override
  String get print => 'Print';

  @override
  String get share => 'Share';

  @override
  String get done => 'Done';

  @override
  String pdfPageHeader(String id, int page, int pages) {
    return 'Keyden - Backup $id - Sheet $page of $pages';
  }

  @override
  String get backupFilePrefix => 'keyden-backup';

  @override
  String get scanHint =>
      'Point at one code at a time and move closer until it fills most of the picture.';

  @override
  String get codeRead => 'Code read.';

  @override
  String get codeDuplicate => 'That code was already read.';

  @override
  String codeOtherCopy(String id) {
    return 'That code is from another backup (it doesn\'t match backup $id…).';
  }

  @override
  String get codeInvalid =>
      'It\'s not a Keyden code, or it wasn\'t read correctly.';

  @override
  String get codeConflict =>
      'That code doesn\'t match one already read: the backup may have been tampered with.';

  @override
  String get scanRestarted => 'Starting over: scan any code.';

  @override
  String get scanQrCodes => 'Scan QR codes';

  @override
  String get retry => 'Try again';

  @override
  String get scanAnyCode => 'Scan any code from the backup';

  @override
  String codesScanned(int received, int total) {
    return '$received of $total codes scanned';
  }

  @override
  String missingList(String list) {
    return 'Missing: $list';
  }

  @override
  String get startOver => 'Start over';

  @override
  String get cameraNoAccess => 'Couldn\'t access the camera.';

  @override
  String get cameraNone => 'This phone has no camera.';

  @override
  String get cameraPermissionDenied =>
      'Keyden doesn\'t have permission to use the camera. You can allow it in the phone\'s Settings › Apps › Keyden › Permissions, or choose the PDF file.';

  @override
  String get cameraOpenFailed => 'Couldn\'t open the camera.';

  @override
  String get errTooLarge => 'The backup is too large';

  @override
  String get errInvalidContent => 'The backup\'s content is not valid';

  @override
  String get errInvalidSize => 'Invalid backup size';

  @override
  String get errNotKeyden => 'It\'s not a Keyden backup';

  @override
  String get errUnsupportedVersion => 'Unsupported backup version';

  @override
  String get errInvalidParams => 'Invalid encryption parameters';

  @override
  String get errBadCompression => 'Invalid compressed data';

  @override
  String get errDecompressedTooLarge =>
      'The decompressed data exceeds the limit';

  @override
  String get errNotPdf => 'The file is not a valid PDF';

  @override
  String get errPdfUnreadable => 'Couldn\'t read the PDF';

  @override
  String get errPdfNoPages => 'The PDF has no pages';

  @override
  String get errPdfNoCodes =>
      'The PDF doesn\'t contain codes from a Keyden backup';

  @override
  String get errPdfForeignCodes =>
      'The PDF\'s codes are not from this backup or are damaged';

  @override
  String errMissingCodes(String list) {
    return 'Missing codes: $list';
  }

  @override
  String get errDamagedCodes =>
      'The codes are damaged or mixed with another backup';

  @override
  String get fileReadFailed => 'Couldn\'t read the file.';

  @override
  String get notPdfOrBackup =>
      'The file is not a PDF or a valid Keyden backup.';

  @override
  String get readingPdf => 'Reading the PDF…';

  @override
  String pdfProgress(int page, int received, String total) {
    return 'Sheet $page read · $received of $total codes';
  }

  @override
  String missingCodesScan(int count) {
    return '$count codes from the backup are missing. You can scan them with the camera.';
  }

  @override
  String readBackupAgain(String error) {
    return '$error. Read the backup again.';
  }

  @override
  String get enterBackupPassword =>
      'Type the master password you had when you made the backup.';

  @override
  String get recover => 'Recover';

  @override
  String get decryptingBackup => 'Decrypting the backup…';

  @override
  String get wrongBackupPassword =>
      'Wrong password (or the backup was tampered with). Try again.';

  @override
  String get savingAccounts => 'Saving your accounts on this phone…';

  @override
  String get vaultExistsNoOverwrite =>
      'A vault already exists; it won\'t be overwritten.';

  @override
  String get restoreSaveFailed =>
      'Couldn\'t save the vault. Nothing was changed; try again.';

  @override
  String get importBackupTitle => 'Import backup';

  @override
  String importChoice(int count) {
    return 'The backup has $count item(s).\n\n• Merge: adds the missing ones and updates those that are newer in the backup.\n• Replace: deletes your current items and keeps only the backup\'s.\n\nYour current master password doesn\'t change.';
  }

  @override
  String get replace => 'Replace';

  @override
  String get merge => 'Merge';

  @override
  String vaultReplaced(int count) {
    return 'Vault replaced: $count item(s).';
  }

  @override
  String importedSummary(int added, int updated) {
    return 'Imported $added new and $updated updated.';
  }

  @override
  String get importFailed => 'Couldn\'t import. Nothing was changed.';

  @override
  String get legacyBackupPrompt =>
      'This file is a backup from an earlier version. Type the master password it was made with.';

  @override
  String get openBackup => 'Open backup';

  @override
  String get open => 'Open';

  @override
  String get wrongPasswordRetry =>
      'Wrong password or tampered file. Try again.';

  @override
  String get recoveryIntro =>
      'Use the PDF backup you exported with Keyden (or the printed sheet) and the master password you had when you made it.';

  @override
  String get scanQrInfo =>
      'With the camera, from the printed sheet or from another screen. In any order.';

  @override
  String get choosePdf => 'Choose PDF file';

  @override
  String get choosePdfInfo =>
      'The backup PDF. It also accepts .cassaforte files from earlier versions.';

  @override
  String codesRead(int received, int total) {
    return '$received of $total codes read';
  }
}
