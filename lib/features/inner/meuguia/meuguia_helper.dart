/// Helpers de formatação de datas e rótulos para a feature Meu Guia.
abstract final class MeuguiaHelper {
  static const _wdLabels = ['DOM', 'SEG', 'TER', 'QUA', 'QUI', 'SEX', 'SÁB'];

  static const _wdFull = [
    'Domingo',
    'Segunda',
    'Terça',
    'Quarta',
    'Quinta',
    'Sexta',
    'Sábado',
  ];

  static const _meses = [
    'janeiro',
    'fevereiro',
    'março',
    'abril',
    'maio',
    'junho',
    'julho',
    'agosto',
    'setembro',
    'outubro',
    'novembro',
    'dezembro',
  ];

  /// Chave de data no formato YYYY-MM-DD.
  static String chaveData(DateTime dia) {
    final mes = dia.month.toString().padLeft(2, '0');
    final diaMes = dia.day.toString().padLeft(2, '0');
    return '${dia.year}-$mes-$diaMes';
  }

  /// Rótulo abreviado do dia da semana.
  static String rotuloDia(DateTime dia) => _wdLabels[dia.weekday % 7];

  /// Rótulo abreviado do dia da semana por índice JS (0=Dom..6=Sáb).
  static String rotuloDiaPorIndice(int index) => _wdLabels[index.clamp(0, 6)];

  /// Subtítulo do header: "Hoje · 8 de julho" ou "Segunda · 9 de julho".
  static String formatarSubtitulo(DateTime dia, int jsDay, bool isHoje) {
    final label = isHoje ? 'Hoje' : _wdFull[jsDay];
    return '$label · ${dia.day} de ${_meses[dia.month - 1]}';
  }
}
