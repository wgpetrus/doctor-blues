import 'package:flutter/material.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import 'package:doctorblues/core/widgets/cards/dblues_listtile.dart';

/// Item de especialidade na lista de busca.
class DbluesOpcaobusca extends StatelessWidget {
  const DbluesOpcaobusca({
    super.key,
    required this.label,
    this.icon = CarbonIcons.stethoscope,
    this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return DbluesListTile(
      titulo: label,
      icone: icon,
      on_tap: onTap,
    );
  }
}
