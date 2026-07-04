const wd_labels = ['DOM', 'SEG', 'TER', 'QUA', 'QUI', 'SEX', 'SÁB'];

const wd_full = [
  'Domingo',
  'Segunda',
  'Terça',
  'Quarta',
  'Quinta',
  'Sexta',
  'Sábado',
];

const meses = [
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

String chaveData(DateTime dia) {
  final mes = dia.month.toString().padLeft(2, '0');
  final dia_mes = dia.day.toString().padLeft(2, '0');
  return '${dia.year}-$mes-$dia_mes';
}

String rotuloDia(DateTime dia) => wd_labels[dia.weekday % 7];

String formatarSubtitulo(DateTime dia, int js_day, bool is_hoje) {
  final label = is_hoje ? 'Hoje' : wd_full[js_day];
  return '$label · ${dia.day} de ${meses[dia.month - 1]}';
}
