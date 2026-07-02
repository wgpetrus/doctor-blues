import '../../../../data/models/busca_model.dart';

/// Repository da feature Busca — integrações de API do fluxo completo.
class BuscaRepository {
  Future<List<EspecialidadeModel>> listarEspecialidadesPopulares() async {
    // TODO: integrar com endpoint GET /especialidades/populares
    throw UnimplementedError();
  }

  Future<List<EspecialidadeModel>> listarTodasEspecialidades() async {
    // TODO: integrar com endpoint GET /especialidades
    throw UnimplementedError();
  }

  Future<List<EspecialidadeModel>> buscarEspecialidades(String query) async {
    // TODO: integrar com endpoint GET /especialidades?query= (normalizacao server-side)
    throw UnimplementedError();
  }

  Future<List<String>> listarSugestoesLocalizacao(String query) async {
    // TODO: integrar com endpoint GET /localizacoes/sugestoes?query=
    throw UnimplementedError();
  }

  Future<List<BuscaProvedorModel>> buscarProvedores({
    required String especialidade,
    required String localizacao,
    String? quando,
    String? convenio,
    bool online = false,
  }) async {
    // TODO: integrar com endpoint GET /provedores (paginado)
    throw UnimplementedError();
  }

  Future<int> obterContagemResultados({
    required String especialidade,
    required String localizacao,
    String? quando,
    String? convenio,
    bool online = false,
  }) async {
    // TODO: integrar com endpoint GET /provedores/contagem
    throw UnimplementedError();
  }
}
