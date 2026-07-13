import 'package:flutter/material.dart';

import '../../../../../app_theme.dart';
import '../../../../../core/widgets/avatars/dblues_avatar.dart';

/// Avatar grande do médico na seção hero (96x96).
class DbluesMedicoavatar extends StatelessWidget {
  const DbluesMedicoavatar({
    super.key,
    required this.photo,
    required this.name,
  });

  final String photo;
  final String name;

  @override
  Widget build(BuildContext context) {
    return DbluesAvatar(
      nome: name,
      foto_url: photo,
      tamanho: DbluesAvatarSize.extra_grande,
      formato: DbluesAvatarShape.arredondado,
      cor_fundo: AppColors.brand40,
      cor_texto: AppColors.textOnColor,
      mostrar_borda: true,
      estilo_sombra: DbluesAvatarSombra.destaque,
    );
  }
}
