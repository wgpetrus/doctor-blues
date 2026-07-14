import 'package:get/get.dart';

import '../../../../app_routes.dart';
import '../../../../data/mocks/usuario_mock.dart';
import 'pages/editarconta/editarconta_view.dart';
import 'helpers/config_model.dart';
import 'helpers/config_repository.dart';

/// Tipo de modal aberto na tela de configuracoes.
enum ConfigModal { termos, privacidade, sobre, emBreve, logout, excluirConta }

/// Gerencia estado e fluxo da tela de configuracoes.
class ConfigController extends GetxController {
  final config_repository = ConfigRepository();

  final usuario = usuarioMock.obs;
  final notificacoes = true.obs;
  final sync_calendario = false.obs;
  final modal_aberto = Rxn<ConfigModal>();
  final nome_feature = ''.obs;

  bool get sheetAberto => modal_aberto.value == ConfigModal.excluirConta;

  void editarPerfil() {
    Get.to(() => const EditarcontaView());
  }

  void toggleNotificacoes() {
    // TODO: chamar perfil_repository.atualizarPreferenciaNotificacoes()
    notificacoes.value = !notificacoes.value;
  }

  void toggleSyncCalendario() {
    // TODO: chamar perfil_repository.atualizarSyncCalendario()
    sync_calendario.value = !sync_calendario.value;
  }

  void abrirTermos() => modal_aberto.value = ConfigModal.termos;

  void abrirPrivacidade() => modal_aberto.value = ConfigModal.privacidade;

  void abrirSobre() => modal_aberto.value = ConfigModal.sobre;

  void abrirEmBreve(String feature) {
    nome_feature.value = feature;
    modal_aberto.value = ConfigModal.emBreve;
  }

  void abrirLogout() => modal_aberto.value = ConfigModal.logout;

  void abrirExcluirConta() => modal_aberto.value = ConfigModal.excluirConta;

  void fecharModal() => modal_aberto.value = null;

  void sairDaConta() {
    // TODO: chamar perfil_repository.logout()
    fecharModal();
    Get.offAllNamed(AppRoutes.auth);
  }

  void excluirConta() {
    // TODO: chamar perfil_repository.excluirConta()
    fecharModal();
  }

  TextoLegalModel? _textoLegal(ConfigModal modal) {
    return switch (modal) {
      ConfigModal.termos => textosLegaisMock['termos'],
      ConfigModal.privacidade => textosLegaisMock['privacidade'],
      ConfigModal.sobre => textosLegaisMock['sobre'],
      _ => null,
    };
  }

  String corpoLegal(ConfigModal modal) => _textoLegal(modal)?.corpo ?? '';

  String tituloLegal(ConfigModal modal) => _textoLegal(modal)?.titulo ?? '';
}
