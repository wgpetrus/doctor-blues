import 'package:get/get.dart';

import '../../../../../app_routes.dart';
import '../../../../../core/widgets/navigation/dblues_bottomnav.dart';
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
  final telehealth = false.obs;
  final medico = Rxn<MedicoModel>();

  final is_novo = true.obs;
  final tipo_index = 0.obs;
  final local_index = 0.obs;
  final locais_abertos = false.obs;
  final avaliacoes_abertas = false.obs;
  final favorito = false.obs;
  final slot_data = RxnString();
  final slot_hora = RxnString();
  final agendado = false.obs;

  @override
  void onInit() {
    super.onInit();
    carregarMedico();
  }

  Future<void> carregarMedico() async {
    // TODO: integrar MedicosRepository
    final perfil = medicoMock[medico_id];
    if (perfil == null) {
      voltar();
      return;
    }

    medico.value = perfil;

    final resumo = _buscarResumoMock();
    if (resumo == null) {
      voltar();
      return;
    }

    _aplicarResumo(resumo);
  }

  MedicoResumoModel? _buscarResumoMock() {
    for (final item in provedoresBuscaMock) {
      if (item.id == medico_id) {
        return MedicoResumoModel(
          id: item.id,
          name: item.name,
          role: item.role,
          address: item.address,
          rating: item.rating,
          reviews: item.reviews,
          photo: item.photo,
          telehealth: item.telehealth,
        );
      }
    }

    for (final item in profissionaisRecomendadosMock) {
      if (item.id == medico_id) {
        final perfil = medico.value;
        return MedicoResumoModel(
          id: item.id,
          name: item.name,
          role: item.role,
          address: perfil?.locations.first.address ?? '',
          rating: item.rating,
          reviews: item.reviews,
          photo: item.photo,
          telehealth: item.telehealth,
        );
      }
    }

    return null;
  }

  void _aplicarResumo(MedicoResumoModel resumo) {
    nome.value = resumo.name;
    especialidade.value = resumo.role;
    endereco.value = resumo.address;
    nota.value = resumo.rating;
    total_avaliacoes.value = resumo.reviews;
    foto.value = resumo.photo;
    telehealth.value = resumo.telehealth;
  }

  void voltar() => Get.back();

  void alternarFavorito() {
    favorito.toggle();
    // TODO: persistir no backend
  }

  void alternarNovo(bool value) => is_novo.value = value;

  void selecionarTipo(int index) => tipo_index.value = index;

  void alternarLocais() => locais_abertos.toggle();

  void selecionarLocal(int index) {
    local_index.value = index;
    locais_abertos.value = false;
  }

  void expandirAvaliacoes() => avaliacoes_abertas.value = true;

  void selecionarHorario(String data, String hora) {
    slot_data.value = data;
    slot_hora.value = hora;
  }

  void cancelarHorario() {
    slot_data.value = null;
    slot_hora.value = null;
  }

  void confirmarHorario() {
    // TODO: integrar com AgendamentoController
    agendado.value = true;
    cancelarHorario();
  }

  void fecharAgendado() => agendado.value = false;

  void verAgenda() {
    fecharAgendado();
    Get.offAllNamed(
      AppRoutes.home,
      arguments: {'tab': BottomNavTab.consultas},
    );
  }

  bool get slot_aberto => slot_data.value != null && slot_hora.value != null;

  bool get presencial => tipo_index.value == 0;

  LocalMedicoModel? get local_atual {
    final perfil = medico.value;
    if (perfil == null || perfil.locations.isEmpty) return null;
    final index = local_index.value.clamp(0, perfil.locations.length - 1);
    return perfil.locations[index];
  }

  List<AvaliacaoModel> get avaliacoes_visiveis {
    final perfil = medico.value;
    if (perfil == null) return const [];

    if (avaliacoes_abertas.value) return perfil.reviews;
    return perfil.reviews.take(3).toList(growable: false);
  }

  @override
  void onClose() {
    super.onClose();
  }
}
