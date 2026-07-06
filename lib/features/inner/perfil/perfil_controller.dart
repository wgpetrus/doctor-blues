import 'package:get/get.dart';

import '../../../../data/mocks/usuario_mock.dart';
import 'pages/editarconta/editarconta_view.dart';
import 'perfil_repository.dart';

/// Tipo de modal aberto na tela de configuracoes.
enum PerfilModal {
  termos,
  privacidade,
  sobre,
  emBreve,
  logout,
  excluirConta,
}

/// Gerencia estado e fluxo da tela de configuracoes.
class PerfilController extends GetxController {
  final perfil_repository = PerfilRepository();

  final usuario = usuarioMock.obs;
  final notificacoes = true.obs;
  final sync_calendario = false.obs;
  final modal_aberto = Rxn<PerfilModal>();
  final nome_feature = ''.obs;

  bool get sheetAberto => modal_aberto.value == PerfilModal.excluirConta;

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

  void abrirTermos() => modal_aberto.value = PerfilModal.termos;

  void abrirPrivacidade() => modal_aberto.value = PerfilModal.privacidade;

  void abrirSobre() => modal_aberto.value = PerfilModal.sobre;

  void abrirEmBreve(String feature) {
    nome_feature.value = feature;
    modal_aberto.value = PerfilModal.emBreve;
  }

  void abrirLogout() => modal_aberto.value = PerfilModal.logout;

  void abrirExcluirConta() => modal_aberto.value = PerfilModal.excluirConta;

  void fecharModal() => modal_aberto.value = null;

  void sairDaConta() {
    // TODO: chamar perfil_repository.logout()
    fecharModal();
  }

  void excluirConta() {
    // TODO: chamar perfil_repository.excluirConta()
    fecharModal();
  }

  String corpoLegal(PerfilModal modal) {
    return switch (modal) {
      PerfilModal.termos => textosLegaisMock['termos']?.body ?? '',
      PerfilModal.privacidade => textosLegaisMock['privacidade']?.body ?? '',
      PerfilModal.sobre => textosLegaisMock['sobre']?.body ?? '',
      _ => '',
    };
  }

  String tituloLegal(PerfilModal modal) {
    return switch (modal) {
      PerfilModal.termos => textosLegaisMock['termos']?.title ?? '',
      PerfilModal.privacidade => textosLegaisMock['privacidade']?.title ?? '',
      PerfilModal.sobre => textosLegaisMock['sobre']?.title ?? '',
      _ => '',
    };
  }
}
