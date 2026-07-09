import '../../features/core/agenda/consulta/consulta_model.dart';
import '../../features/inner/prescricao/prescricao_model.dart';

/// Gera um horario ISO relativo a "agora" para manter os rotulos coerentes.
String _at(int dayOffset, int hour, [int min = 0]) {
  final d = DateTime.now().add(Duration(days: dayOffset));
  return DateTime(d.year, d.month, d.day, hour, min).toIso8601String();
}

/// Consultas futuras do paciente (aba Futuras).
final List<ConsultaModel> consultasFuturasMock = [
  ConsultaModel(
    id: 'f1',
    nome_medico: 'Dra. Helena Marques',
    servico: 'Consulta ortopédica',
    tipo: ConsultaTipo.presencial,
    inicio: _at(2, 9, 0),
    status: ConsultaStatus.aguardando,
    foto: 'https://randomuser.me/api/portraits/women/68.jpg',
  ),
  ConsultaModel(
    id: 'f2',
    nome_medico: 'Dr. Bruno Aragão',
    servico: 'Retorno · Medicina esportiva',
    tipo: ConsultaTipo.online,
    inicio: _at(5, 14, 30),
    status: ConsultaStatus.aguardando,
    foto: 'https://randomuser.me/api/portraits/men/75.jpg',
  ),
  ConsultaModel(
    id: 'f3',
    nome_medico: 'Dra. Juliana Andrade',
    servico: 'Avaliação dermatológica',
    tipo: ConsultaTipo.presencial,
    inicio: _at(9, 11, 0),
    status: ConsultaStatus.aguardando,
    foto: 'https://randomuser.me/api/portraits/women/44.jpg',
  ),
];

/// Consultas concluidas do paciente (aba Completas).
final List<ConsultaModel> consultasCompletasMock = [
  ConsultaModel(
    id: 'c1',
    nome_medico: 'Dr. Rafael Tavares',
    servico: 'Consulta clínica',
    tipo: ConsultaTipo.online,
    inicio: _at(-8, 10, 0),
    status: ConsultaStatus.concluida,
    foto: 'https://randomuser.me/api/portraits/men/32.jpg',
  ),
  ConsultaModel(
    id: 'c2',
    nome_medico: 'Dra. Patrícia Vasconcelos',
    servico: 'Consulta dermatológica',
    tipo: ConsultaTipo.presencial,
    inicio: _at(-21, 15, 30),
    status: ConsultaStatus.concluida,
    foto: 'https://randomuser.me/api/portraits/women/12.jpg',
    tem_avaliacao: true,
  ),
];

/// Consultas canceladas do paciente (aba Canceladas).
final List<ConsultaModel> consultasCanceladasMock = [
  ConsultaModel(
    id: 'x1',
    nome_medico: 'Dr. Marco Cavalcante',
    servico: 'Consulta ortopédica',
    tipo: ConsultaTipo.presencial,
    inicio: _at(-3, 8, 30),
    status: ConsultaStatus.cancelada,
    foto: 'https://randomuser.me/api/portraits/men/52.jpg',
  ),
];

/// Itens do checklist de preparo exibidos no detalhe da consulta.
const List<(String, String)> consultaChecklistMock = [
  ('Adicione seu convênio', 'Menos de 1 minuto'),
  ('Envie foto do seu documento', 'Menos de 1 minuto'),
  ('Preencha os formulários', '5–10 minutos'),
];

/// Orientacoes iniciais exibidas no detalhe da consulta.
const List<String> consultaGuiaMock = [
  'Chegue 15 minutos antes, principalmente se for a primeira consulta.',
  'Leve um documento com foto e a carteirinha do convênio.',
];

/// Orientacoes extras reveladas ao tocar em "Ver mais".
const List<String> consultaGuiaExtraMock = [
  'Anote as dúvidas que quiser tirar com o médico e leve com você.',
  'Informe alergias e medicamentos de uso contínuo na recepção.',
];

/// Texto do convênio exibido no detalhe da consulta.
const consultaConvenioMock =
    'Esta consulta é coberta pelo seu plano Unimed · Nacional.';

/// Endereço do consultório exibido no detalhe presencial.
const consultaEnderecoMock = (
  nome: 'Centro de Ortopedia e Esporte',
  endereco: 'Av. Santos Dumont, 1500 · Aldeota, Fortaleza – CE',
);

/// Prescricoes emitidas para o paciente (aba Prescricoes).
const List<PrescricaoModel> prescricoesMock = [
  PrescricaoModel(
    id: 'p1',
    medicamento: 'Ibuprofeno 600mg',
    status: PrescricaoStatus.ativa,
    dosagem: '1 comprimido',
    frequencia: '8 em 8 horas',
    duracao: 'Por 5 dias',
    profissional: 'Dra. Helena Marques',
    especialidade: 'Ortopedista',
    emitida_em: '2026-06-24',
    expira_em: '2026-12-24',
    observacao:
        'Tomar após as refeições. Suspender em caso de dor no estômago.',
  ),
  PrescricaoModel(
    id: 'p2',
    medicamento: 'Dipirona 1g',
    status: PrescricaoStatus.expirada,
    dosagem: '1 comprimido',
    frequencia: 'Se dor ou febre',
    profissional: 'Dr. Rafael Tavares',
    especialidade: 'Clínico Geral',
    emitida_em: '2026-05-10',
    expira_em: '2026-06-10',
  ),
];
