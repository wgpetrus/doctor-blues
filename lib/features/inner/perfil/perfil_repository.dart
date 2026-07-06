/// Integracao com backend para configuracoes de perfil.
class PerfilRepository {
  Future<void> atualizarPreferenciaNotificacoes(bool valor) async {
    // TODO: integrar com endpoint PUT /usuario/preferencias/notificacoes
  }

  Future<void> atualizarSyncCalendario(bool valor) async {
    // TODO: integrar com endpoint PUT /usuario/preferencias/sync-calendario
  }

  Future<void> logout() async {
    // TODO: integrar com endpoint POST /auth/logout
  }

  Future<void> excluirConta() async {
    // TODO: integrar com endpoint DELETE /usuario
  }
}
