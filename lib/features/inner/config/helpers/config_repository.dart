/// Integracao com backend para configuracoes e conta do usuario.
class ConfigRepository {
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

  Future<void> salvarConta() async {
    // TODO: integrar com endpoint PUT /usuario
  }

  Future<void> atualizarFoto() async {
    // TODO: integrar com endpoint POST /usuario/foto
  }
}
