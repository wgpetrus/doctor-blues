import '../consulta/consulta_model.dart';

/// Helpers de formatação de datas e status para a feature de agenda.
abstract final class AgendaHelper {
  static const _diasSemana = ['Dom', 'Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb'];
  static const _meses = [
    'jan', 'fev', 'mar', 'abr', 'mai', 'jun',
    'jul', 'ago', 'set', 'out', 'nov', 'dez',
  ];

  /// Formata um ISO string para "Dom, 5 jul".
  static String formatarData(String iso) {
    final d = DateTime.parse(iso);
    final base =
        '${_diasSemana[d.weekday % 7]}, ${d.day} ${_meses[d.month - 1]}';
    return d.year == DateTime.now().year ? base : '$base ${d.year}';
  }

  /// Formata um ISO string para "09:00".
  static String formatarHora(String iso) {
    final d = DateTime.parse(iso);
    return '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
  }

  /// Calcula horas até o horário ISO.
  static double horasAte(String iso) {
    return DateTime.parse(iso).difference(DateTime.now()).inMilliseconds /
        3600000;
  }

  /// Formata tempo relativo: "em 2 dias", "em 5h 30min", "em 15 min".
  static String formatarRelativo(String iso) {
    final h = horasAte(iso);
    if (h < 0) return 'iniciada';
    if (h < 1) return 'em ${_max(1, (h * 60).round())} min';
    if (h < 24) {
      final hh = h.floor();
      final mm = ((h - hh) * 60).round();
      return mm > 0 ? 'em ${hh}h ${mm}min' : 'em ${hh}h';
    }
    final dias = (h / 24).round();
    return dias == 1 ? 'em 1 dia' : 'em $dias dias';
  }

  /// Rótulo do status da consulta.
  static String rotuloStatus(ConsultaStatus status) {
    switch (status) {
      case ConsultaStatus.aguardando:
        return 'Aguardando';
      case ConsultaStatus.concluida:
        return 'Concluída';
      case ConsultaStatus.cancelada:
        return 'Cancelada';
    }
  }

  /// Iniciais do nome do médico para avatar fallback.
  static String iniciais(String nome) {
    final partes = nome.trim().split(RegExp(r'\s+'));
    if (partes.length >= 2) {
      return '${partes.first[0]}${partes.last[0]}'.toUpperCase();
    }
    return partes.first.isNotEmpty ? partes.first[0].toUpperCase() : '?';
  }

  /// Formata um ISO string para "Domingo, 5 jul às 09:00".
  static String formatarQuandoCompleto(String iso) {
    const dias = [
      'Domingo', 'Segunda', 'Terça', 'Quarta', 'Quinta', 'Sexta', 'Sábado',
    ];
    final d = DateTime.parse(iso);
    return '${dias[d.weekday % 7]}, ${d.day} ${_meses[d.month - 1]} às ${formatarHora(iso)}';
  }

  /// Verifica se a consulta pode ser cancelada (mínimo 72h de antecedência).
  static bool podeCancelar(String inicio) => horasAte(inicio) > 72;

  static int _max(int a, int b) => a > b ? a : b;
}
