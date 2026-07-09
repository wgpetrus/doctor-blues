import 'package:get/get.dart';

import '../../../../../data/mocks/busca_mock.dart';
import '../../../../../data/mocks/profissionais_mock.dart';
import '../../../../../data/mocks/perfilmedico_mock.dart';
import '../medico_model.dart';

/// Gerencia estado e fluxo da tela de detalhes do médico.
class DetalhesmedicoController extends GetxController {
  DetalhesmedicoController({required this.medico_id});

  final String medico_id;

  final nome = ''.obs;
  final especialidade = ''.obs;
  final endereco = ''.obs;
  final nota = 0.0.obs;
  final total_avaliacoes = 0.obs;
  final foto = ''.obs;
  final telemedicina = false.obs;
  final medico = Rxn<MedicoModel>();

  final local_index = 0.obs;
  final locais_abertos = false.obs;
  final avaliacoes_abertas = false.obs;
  final favorito = false.obs;

  @override
  void onInit() {
    super.onInit();
    carregarMedico();
  }

  Future<void> carregarMedico() async {
    // TODO: integrar MedicoRepository
    final perfil = medicoMock[medico_id];
    if (perfil == null) {
      voltar();
      return;
    }

    medico.value = perfil;

    if (!_aplicarResumoDeMocks(perfil)) {
      voltar();
    }
  }

  bool _aplicarResumoDeMocks(MedicoModel perfil) {
    for (final item in provedoresBuscaMock) {
      if (item.id == medico_id) {
        _aplicarResumo(
          nome: item.nome,
          especialidade: item.especialidade,
          endereco: item.endereco,
          nota: item.nota,
          total_avaliacoes: item.total_avaliacoes,
          foto: item.foto,
          telemedicina: item.telemedicina,
        );
        return true;
      }
    }

    for (final item in profissionaisRecomendadosMock) {
      if (item.id == medico_id) {
        _aplicarResumo(
          nome: item.nome,
          especialidade: item.especialidade,
          endereco: perfil.consultorios.isNotEmpty
              ? perfil.consultorios.first.endereco
              : '',
          nota: item.nota,
          total_avaliacoes: item.total_avaliacoes,
          foto: item.foto,
          telemedicina: item.telemedicina,
        );
        return true;
      }
    }

    return false;
  }

  void _aplicarResumo({
    required String nome,
    required String especialidade,
    required String endereco,
    required double nota,
    required int total_avaliacoes,
    required String foto,
    required bool telemedicina,
  }) {
    this.nome.value = nome;
    this.especialidade.value = especialidade;
    this.endereco.value = endereco;
    this.nota.value = nota;
    this.total_avaliacoes.value = total_avaliacoes;
    this.foto.value = foto;
    this.telemedicina.value = telemedicina;
  }

  void voltar() => Get.back();

  void alternarFavorito() {
    favorito.toggle();
    // TODO: persistir no backend
  }

  void alternarLocais() => locais_abertos.toggle();

  void selecionarLocal(int index) {
    local_index.value = index;
    locais_abertos.value = false;
  }

  void expandirAvaliacoes() => avaliacoes_abertas.value = true;

  ConsultorioModel? get local_atual {
    final perfil = medico.value;
    if (perfil == null || perfil.consultorios.isEmpty) return null;
    final index = local_index.value.clamp(0, perfil.consultorios.length - 1);
    return perfil.consultorios[index];
  }

  List<ReviewMedicoModel> get avaliacoes_visiveis {
    final perfil = medico.value;
    if (perfil == null) return const [];

    if (avaliacoes_abertas.value) return perfil.avaliacoes;
    return perfil.avaliacoes.take(3).toList(growable: false);
  }

  @override
  void onClose() {
    super.onClose();
  }
}
