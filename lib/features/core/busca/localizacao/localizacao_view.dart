import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';
import '../../../../app_theme.dart';
import '../../../../core/widgets/cards/dblues_listtile.dart';
import '../../../../core/widgets/inputs/dbluestextfield_widget.dart';
import '../../../../core/widgets/navigation/dblues_appbar.dart';
import 'localizacao_controller.dart';

/// Tela de selecao de localizacao.
class LocalizacaoView extends StatelessWidget {
  const LocalizacaoView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LocalizacaoController());

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            DbluesAppBar.padrao(
              titulo: 'Localização',
              rotulo_esquerda: 'Voltar',
              on_rotulo_tap: controller.voltar,
              mostrar_voltar: false,
            ),
            DbluesTextField.busca(
              controlador: controller.query_controller,
              sugestao: 'Bairro, cidade ou CEP',
              onChanged: controller.atualizarQuery,
              onClear: controller.limparQuery,
              icone_inicio: CarbonIcons.location,
            ),
            Expanded(child: Obx(() => _buildContent(controller))),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(LocalizacaoController controller) {
    final query = controller.query.value.trim();

    return ListView(
      children: [
        _buildCurrentLocation(controller),
        if (query.isNotEmpty) _buildSearchQuery(controller, query),
        ..._buildSuggestions(controller, query),
      ],
    );
  }

  Widget _buildCurrentLocation(LocalizacaoController controller) {
    return _buildLocationOption(
      icon: CarbonIcons.location_current,
      label: 'Usar localização atual',
      is_muted: true,
      onTap: () => controller.selecionarLocalizacao('Localização atual'),
    );
  }

  Widget _buildSearchQuery(LocalizacaoController controller, String query) {
    return _buildLocationOption(
      icon: CarbonIcons.search,
      label: '"$query"',
      onTap: () => controller.selecionarLocalizacao(query),
    );
  }

  List<Widget> _buildSuggestions(
    LocalizacaoController controller,
    String query,
  ) {
    return controller.sugestoesFiltradas
        .map(
          (s) => _buildLocationOption(
            icon: CarbonIcons.map,
            label: s,
            is_muted: true,
            onTap: () => controller.selecionarLocalizacao(s),
          ),
        )
        .toList();
  }

  Widget _buildLocationOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool is_muted = false,
  }) {
    return DbluesListTile(
      titulo: label,
      icone: icon,
      on_tap: onTap,
      icone_destaque: !is_muted,
      icone_mudo: is_muted,
    );
  }
}
