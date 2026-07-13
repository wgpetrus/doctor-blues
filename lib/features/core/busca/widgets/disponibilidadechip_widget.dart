import 'package:flutter/material.dart';

import 'package:doctorblues/core/widgets/chips/dblues_chip.dart';
import '../helpers/busca_model.dart';

/// Chip de disponibilidade (dia com horarios).
class DbluesDisponibilidadechip extends StatelessWidget {
  const DbluesDisponibilidadechip({super.key, required this.day, this.onTap});

  final DisponibilidadeDiaModel day;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final has_slots = day.total > 0;

    return DbluesChip(
      rotulo: day.label,
      subtitulo: has_slots
          ? '${day.total} horário${day.total > 1 ? 's' : ''}'
          : 'Sem horários',
      estilo: has_slots
          ? DbluesChipStyle.destaque
          : DbluesChipStyle.desabilitado,
      layout: DbluesChipLayout.coluna,
      mostrar_borda: false,
      on_tap: has_slots ? onTap : null,
    );
  }
}
