import 'package:flutter/foundation.dart';

/// Logger padrão do app — único ponto autorizado para [debugPrint].
abstract final class Logger {
  /// Fluxo não consegue continuar normalmente.
  static void erro(String mensagem) => _registrar('ERRO', mensagem);

  /// Fluxo continua utilizando fallback.
  static void aviso(String mensagem) => _registrar('AVISO', mensagem);

  /// Evento relevante de negócio (somente em debug).
  static void info(String mensagem) {
    if (kDebugMode) _registrar('INFO', mensagem);
  }

  static void _registrar(String nivel, String mensagem) {
    debugPrint('[$nivel] $mensagem');
  }
}
