import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../storage/vault_store.dart';

/// Duración del cronómetro de desbloqueo, elegida en Ajustes. Se guarda en
/// un archivo aparte (no es un secreto: solo el número de minutos).
class UnlockTimerSettings extends ChangeNotifier {
  /// Sin [store] (en pruebas) solo se recuerda en memoria.
  UnlockTimerSettings([this._store]);

  final VaultStore? _store;

  static const List<Duration> options = [
    Duration(minutes: 1),
    Duration(minutes: 5),
    Duration(minutes: 15),
    Duration(minutes: 30),
  ];
  static const Duration defaultDuration = Duration(minutes: 5);

  Duration _duration = defaultDuration;
  Duration get duration => _duration;

  /// Lee la duración guardada. Si no hay o no es válida, queda la de
  /// siempre.
  Future<void> load() async {
    final store = _store;
    if (store == null) return;
    try {
      if (!await store.exists()) return;
      final doc = jsonDecode(utf8.decode(await store.read()));
      final minutes = doc is Map<String, Object?> ? doc['minutes'] : null;
      final match = options.where((d) => d.inMinutes == minutes);
      if (match.isNotEmpty) {
        _duration = match.first;
        notifyListeners();
      }
    } catch (_) {
      // Archivo dañado: se usa la duración por defecto.
    }
  }

  Future<void> setDuration(Duration duration) async {
    if (!options.contains(duration)) {
      throw ArgumentError.value(duration, 'duration', 'Duración no válida');
    }
    await _store?.writeAtomic(
      Uint8List.fromList(
        utf8.encode(jsonEncode({'minutes': duration.inMinutes})),
      ),
    );
    _duration = duration;
    notifyListeners();
  }

  /// «1 minuto», «5 minutos».
  static String label(Duration d) =>
      d.inMinutes == 1 ? '1 minuto' : '${d.inMinutes} minutos';
}
