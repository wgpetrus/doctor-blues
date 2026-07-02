import '../models/historico_model.dart';

/// Historico de atendimentos exibido no detalhe do paciente (visao clinica).
const List<HistoricoItemModel> pacienteHistoricoMock = [
  HistoricoItemModel(
    date: '09/05/2026',
    time: '14:30',
    person: 'Dr. Rafael Tavares',
    type: 'Consulta',
    status: 'confirmed',
    statusLabel: 'Realizada',
  ),
  HistoricoItemModel(
    date: '22/04/2026',
    time: '10:00',
    person: 'Dra. Juliana Andrade',
    type: 'Retorno',
    status: 'confirmed',
    statusLabel: 'Realizada',
  ),
  HistoricoItemModel(
    date: '15/03/2026',
    time: '09:30',
    person: 'Dr. Rafael Tavares',
    type: 'Avaliação',
    status: 'canceled',
    statusLabel: 'Cancelada',
  ),
  HistoricoItemModel(
    date: '08/02/2026',
    time: '16:00',
    person: 'Dr. Marco Cavalcante',
    type: 'Consulta',
    status: 'confirmed',
    statusLabel: 'Realizada',
  ),
  HistoricoItemModel(
    date: '20/12/2025',
    time: '11:00',
    person: 'Dr. Rafael Tavares',
    type: 'Consulta',
    status: 'confirmed',
    statusLabel: 'Realizada',
  ),
];

/// Observacoes clinicas registradas sobre o paciente.
const List<ObservacaoModel> pacienteObservacoesMock = [
  ObservacaoModel(
    author: 'Dr. Rafael Tavares',
    date: '09 mai 2026',
    body:
        'Paciente apresentou melhora significativa. Manter medicação atual e retornar em 30 dias para reavaliação.',
  ),
  ObservacaoModel(
    author: 'Dra. Juliana Andrade',
    date: '22 abr 2026',
    body:
        'Alergia confirmada a dipirona. Adicionar à ficha de restrições. Prescrição substituída por paracetamol.',
  ),
  ObservacaoModel(
    author: 'Dr. Rafael Tavares',
    date: '08 fev 2026',
    body:
        'Pressão arterial estável. Solicitados exames de rotina para próxima consulta.',
  ),
];

/// Proximos agendamentos exibidos no detalhe do profissional (visao clinica).
const List<HistoricoItemModel> profissionalProximosMock = [
  HistoricoItemModel(
    date: '14/05/2026',
    time: '09:00',
    person: 'Marina Vasconcelos',
    type: 'Consulta',
    status: 'confirmed',
    statusLabel: 'Confirmado',
  ),
  HistoricoItemModel(
    date: '14/05/2026',
    time: '10:30',
    person: 'Pedro Lima',
    type: 'Retorno',
    status: 'confirmed',
    statusLabel: 'Confirmado',
  ),
  HistoricoItemModel(
    date: '15/05/2026',
    time: '08:00',
    person: 'Camila Souza',
    type: 'Avaliação',
    status: 'pending',
    statusLabel: 'Pendente',
  ),
  HistoricoItemModel(
    date: '16/05/2026',
    time: '14:00',
    person: 'Diego Macêdo',
    type: 'Consulta',
    status: 'confirmed',
    statusLabel: 'Confirmado',
  ),
];

/// Historico de atendimentos exibido no detalhe do profissional.
const List<HistoricoItemModel> profissionalHistoricoMock = [
  HistoricoItemModel(
    date: '09/05/2026',
    time: '14:30',
    person: 'Ana Beatriz Carneiro',
    type: 'Consulta',
    status: 'confirmed',
    statusLabel: 'Realizada',
  ),
  HistoricoItemModel(
    date: '07/05/2026',
    time: '10:00',
    person: 'Lucas Albuquerque',
    type: 'Retorno',
    status: 'confirmed',
    statusLabel: 'Realizada',
  ),
  HistoricoItemModel(
    date: '05/05/2026',
    time: '09:30',
    person: 'Fernanda Castro',
    type: 'Avaliação',
    status: 'canceled',
    statusLabel: 'Cancelada',
  ),
  HistoricoItemModel(
    date: '28/04/2026',
    time: '16:00',
    person: 'Bruno Aragão',
    type: 'Consulta',
    status: 'confirmed',
    statusLabel: 'Realizada',
  ),
  HistoricoItemModel(
    date: '22/04/2026',
    time: '11:00',
    person: 'Letícia Oliveira',
    type: 'Consulta',
    status: 'confirmed',
    statusLabel: 'Realizada',
  ),
];
