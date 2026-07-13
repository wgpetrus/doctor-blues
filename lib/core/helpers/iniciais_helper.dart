/// Helper para extrair iniciais de nomes em avatares e identificação.
abstract final class IniciaisHelper {
  /// Retorna até duas iniciais do nome (primeiro e último termo).
  static String extrair(String nome) {
    final partes = nome.trim().split(RegExp(r'\s+'));
    if (partes.length >= 2) {
      return '${partes.first[0]}${partes.last[0]}'.toUpperCase();
    }
    return partes.first.isNotEmpty ? partes.first[0].toUpperCase() : '?';
  }
}
