import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';
import '../../../../app_theme.dart';
import '../widgets/searchfield_widget.dart';
import '../widgets/topbar_widget.dart';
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
            DbluesTopbar(
              title: 'Localização',
              leftLabel: 'Voltar',
              onLeftTap: controller.voltar,
            ),
            Obx(
              () => DbluesSearchfield(
                query: controller.query.value,
                placeholder: 'Bairro, cidade ou CEP',
                onChanged: controller.atualizarQuery,
                onClear: controller.limparQuery,
                icon: const Icon(CarbonIcons.location),
              ),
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
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s05,
          vertical: AppSpacing.s05,
        ),
        decoration: BoxDecoration(
          color: AppColors.layer01,
          border: Border(bottom: BorderSide(color: AppColors.borderSubtle)),
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: is_muted ? null : AppColors.brand10,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 16,
                color: is_muted ? AppColors.textSecondary : AppColors.brand60,
              ),
            ),
            const SizedBox(width: AppSpacing.s04),
            Expanded(
              child: Text(
                label,
                style: Get.textTheme.bodyLarge?.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
