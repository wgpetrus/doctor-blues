/// Validações reutilizáveis/genéricas do app.
abstract final class ValidationsHelper {
  static final _emailRe = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

  /// Retorna `true` se [value] for um e-mail com formato válido.
  static bool isEmail(String value) {
    return _emailRe.hasMatch(value.trim());
  }

  // TODO: adicionar demais validações genéricas (cpf, phone, password rules, etc.)
}
