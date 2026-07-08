import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../../app_theme.dart';
import 'config_controller.dart';
import 'widgets/cartoidentificacao_widget.dart';
import 'widgets/configmodal_widget.dart';
import 'widgets/opcaoperfil_widget.dart';
import 'widgets/secaoperfil_widget.dart';
import 'widgets/confirmacaosheet_widget.dart';

/// Tela de configuracoes do paciente.
class ConfigView extends StatelessWidget {
  const ConfigView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ConfigController>();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: AppSpacing.s07),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildHeader(),
                  Obx(
                    () => DbluesCartoidentificacao(
                      nome: controller.usuario.value.nome,
                      email: controller.usuario.value.email,
                      onEdit: controller.editarPerfil,
                    ),
                  ),
                  Obx(() => _buildConta(controller)),
                  _buildSuporte(controller),
                  _buildLegal(controller),
                  _buildExcluir(controller),
                  _buildFooter(controller),
                ],
              ),
            ),
          ),
          Obx(() => _buildOverlay(controller)),
          Obx(() => _buildExcluirSheet(controller)),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s05,
        AppSpacing.s05,
        AppSpacing.s05,
        AppSpacing.s04,
      ),
      decoration: const BoxDecoration(
        color: AppColors.layer01,
        border: Border(bottom: BorderSide(color: AppColors.borderSubtle)),
      ),
      child: Text(
        'Perfil',
        style: Get.textTheme.displaySmall?.copyWith(
          fontSize: 22,
          letterSpacing: -0.1,
        ),
      ),
    );
  }

  Widget _buildConta(ConfigController controller) {
    return DbluesSecaoperfil(
      title: 'Conta',
      children: [
        DbluesOpcaoperfil(
          icon: CarbonIcons.user,
          label: 'Dados da conta',
          onTap: controller.editarPerfil,
        ),
        DbluesOpcaoperfil(
          icon: CarbonIcons.notification,
          label: 'Notificações',
          isToggle: true,
          toggleValue: controller.notificacoes.value,
          onToggle: (_) => controller.toggleNotificacoes(),
        ),
        DbluesOpcaoperfil(
          icon: CarbonIcons.calendar,
          label: 'Sincronizar com calendário',
          isToggle: true,
          toggleValue: controller.sync_calendario.value,
          onToggle: (_) => controller.toggleSyncCalendario(),
        ),
        DbluesOpcaoperfil(
          icon: CarbonIcons.password,
          label: 'Login e segurança',
          isLast: true,
          onTap: () => controller.abrirEmBreve('Login e segurança'),
        ),
      ],
    );
  }

  Widget _buildSuporte(ConfigController controller) {
    return DbluesSecaoperfil(
      title: 'Suporte',
      children: [
        DbluesOpcaoperfil(
          icon: CarbonIcons.chat,
          label: 'Fale conosco',
          onTap: () => controller.abrirEmBreve('Fale conosco'),
        ),
        DbluesOpcaoperfil(
          icon: CarbonIcons.face_satisfied,
          label: 'Enviar feedback',
          onTap: () => controller.abrirEmBreve('Enviar feedback'),
        ),
        DbluesOpcaoperfil(
          icon: CarbonIcons.share,
          label: 'Compartilhar o DoctorBlues',
          onTap: () => controller.abrirEmBreve('Compartilhar'),
        ),
        DbluesOpcaoperfil(
          icon: CarbonIcons.information,
          label: 'Sobre',
          isLast: true,
          onTap: controller.abrirSobre,
        ),
      ],
    );
  }

  Widget _buildLegal(ConfigController controller) {
    return DbluesSecaoperfil(
      title: 'Legal',
      children: [
        DbluesOpcaoperfil(
          icon: CarbonIcons.document,
          label: 'Termos de uso',
          onTap: controller.abrirTermos,
        ),
        DbluesOpcaoperfil(
          icon: CarbonIcons.security,
          label: 'Política de privacidade',
          onTap: controller.abrirPrivacidade,
        ),
        DbluesOpcaoperfil(
          icon: CarbonIcons.settings_adjust,
          label: 'Preferências de privacidade',
          isLast: true,
          onTap: () => controller.abrirEmBreve('Preferências de privacidade'),
        ),
      ],
    );
  }

  Widget _buildExcluir(ConfigController controller) {
    return DbluesSecaoperfil(
      children: [
        DbluesOpcaoperfil(
          icon: CarbonIcons.trash_can,
          label: 'Excluir minha conta',
          isDanger: true,
          isLast: true,
          onTap: controller.abrirExcluirConta,
        ),
      ],
    );
  }

  Widget _buildFooter(ConfigController controller) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s05,
        AppSpacing.s06,
        AppSpacing.s05,
        0,
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: controller.abrirLogout,
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(minHeight: 48),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.layer01,
                border: Border.all(color: AppColors.dangerBorder),
              ),
              child: Text(
                'Sair da conta',
                style: Get.textTheme.labelLarge?.copyWith(
                  color: AppColors.dangerText,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.s05),
          Text(
            'DoctorBlues · v1.0.0',
            style: Get.textTheme.labelSmall?.copyWith(
              color: AppColors.textPlaceholder,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverlay(ConfigController controller) {
    final modal = controller.modal_aberto.value;
    if (modal == null) return const SizedBox.shrink();
    if (modal == ConfigModal.excluirConta) return const SizedBox.shrink();

    if (modal == ConfigModal.emBreve) {
      return DbluesConfigModal(
        label: 'Em breve',
        title: controller.nome_feature.value,
        onClose: controller.fecharModal,
        acoes: [
          ConfigModalAcao(
            label: 'Entendi',
            estilo: ConfigModalEstilo.primario,
            onTap: controller.fecharModal,
          ),
        ],
        child: Text(
          'Esta seção estará disponível em uma próxima atualização.',
          style: Get.textTheme.bodyMedium?.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      );
    }

    if (modal == ConfigModal.logout) {
      return DbluesConfigModal(
        label: 'Conta',
        title: 'Sair da conta?',
        onClose: controller.fecharModal,
        acoes: [
          ConfigModalAcao(
            label: 'Cancelar',
            onTap: controller.fecharModal,
          ),
          ConfigModalAcao(
            label: 'Sair',
            estilo: ConfigModalEstilo.primario,
            onTap: controller.sairDaConta,
          ),
        ],
        child: Text(
          'Você precisará entrar novamente com seu e-mail e senha para acessar o DoctorBlues.',
          style: Get.textTheme.bodyMedium?.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      );
    }

    return DbluesConfigModal(
      label: 'DoctorBlues',
      title: controller.tituloLegal(modal),
      onClose: controller.fecharModal,
      acoes: [
        ConfigModalAcao(
          label: 'Fechar',
          estilo: ConfigModalEstilo.primario,
          onTap: controller.fecharModal,
        ),
      ],
      child: Text(
        controller.corpoLegal(modal),
        style: Get.textTheme.bodyMedium?.copyWith(
          color: AppColors.textSecondary,
          height: 1.6,
        ),
      ),
    );
  }

  Widget _buildExcluirSheet(ConfigController controller) {
    return DbluesConfirmacaosheet(
      isOpen: controller.modal_aberto.value == ConfigModal.excluirConta,
      onClose: controller.fecharModal,
      onConfirm: controller.excluirConta,
      title: 'Deseja excluir permanentemente sua conta?',
      description:
          'Ao fazer isso, você não poderá mais agendar consultas nem ver seu histórico de atendimentos. Deseja continuar?',
      confirmLabel: 'Excluir minha conta',
    );
  }
}
