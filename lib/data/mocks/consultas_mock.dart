import '../models/consulta_model.dart';
import '../models/prescricao_model.dart';

/// Gera um horario ISO relativo a "agora" para manter os rotulos "em X dias" coerentes.
String _at(int dayOffset, int hour, [int min = 0]) {
  final d = DateTime.now().add(Duration(days: dayOffset));
  return DateTime(d.year, d.month, d.day, hour, min).toIso8601String();
}

/// Consultas futuras do paciente (aba Futuras).
final List<ConsultaModel> consultasFuturasMock = [
  ConsultaModel(
    id: 'f1',
    doctor: 'Dra. Helena Marques',
    service: 'Consulta ortopédica',
    kind: ConsultaKind.presencial,
    start: _at(2, 9, 0),
    status: ConsultaStatus.aguardando,
    photo: 'https://randomuser.me/api/portraits/women/68.jpg',
  ),
  ConsultaModel(
    id: 'f2',
    doctor: 'Dr. Bruno Aragão',
    service: 'Retorno · Medicina esportiva',
    kind: ConsultaKind.online,
    start: _at(5, 14, 30),
    status: ConsultaStatus.aguardando,
    photo: 'https://randomuser.me/api/portraits/men/75.jpg',
  ),
  ConsultaModel(
    id: 'f3',
    doctor: 'Dra. Juliana Andrade',
    service: 'Avaliação dermatológica',
    kind: ConsultaKind.presencial,
    start: _at(9, 11, 0),
    status: ConsultaStatus.aguardando,
    photo: 'https://randomuser.me/api/portraits/women/44.jpg',
  ),
];

/// Consultas concluidas do paciente (aba Completas).
final List<ConsultaModel> consultasCompletasMock = [
  ConsultaModel(
    id: 'c1',
    doctor: 'Dr. Rafael Tavares',
    service: 'Consulta clínica',
    kind: ConsultaKind.online,
    start: _at(-8, 10, 0),
    status: ConsultaStatus.concluida,
    photo: 'https://randomuser.me/api/portraits/men/32.jpg',
    hasReview: false,
  ),
  ConsultaModel(
    id: 'c2',
    doctor: 'Dra. Patrícia Vasconcelos',
    service: 'Consulta dermatológica',
    kind: ConsultaKind.presencial,
    start: _at(-21, 15, 30),
    status: ConsultaStatus.concluida,
    photo: 'https://randomuser.me/api/portraits/women/12.jpg',
    hasReview: true,
  ),
];

/// Consultas canceladas do paciente (aba Canceladas).
final List<ConsultaModel> consultasCanceladasMock = [
  ConsultaModel(
    id: 'x1',
    doctor: 'Dr. Marco Cavalcante',
    service: 'Consulta ortopédica',
    kind: ConsultaKind.presencial,
    start: _at(-3, 8, 30),
    status: ConsultaStatus.cancelada,
    photo: 'https://randomuser.me/api/portraits/men/52.jpg',
  ),
];

/// Prescricoes emitidas para o paciente (aba Prescricoes).
const List<PrescricaoModel> prescricoesMock = [
  PrescricaoModel(
    id: 'p1',
    medication: 'Ibuprofeno 600mg',
    status: PrescricaoStatus.ativa,
    dosage: '1 comprimido',
    frequency: '8 em 8 horas',
    duration: 'Por 5 dias',
    professional: 'Dra. Helena Marques',
    specialty: 'Ortopedista',
    issuedAt: '2026-06-24',
    expiresAt: '2026-12-24',
    notes: 'Tomar após as refeições. Suspender em caso de dor no estômago.',
  ),
  PrescricaoModel(
    id: 'p2',
    medication: 'Dipirona 1g',
    status: PrescricaoStatus.expirada,
    dosage: '1 comprimido',
    frequency: 'Se dor ou febre',
    professional: 'Dr. Rafael Tavares',
    specialty: 'Clínico Geral',
    issuedAt: '2026-05-10',
    expiresAt: '2026-06-10',
  ),
];
