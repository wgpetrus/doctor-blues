import '../models/agendamento_model.dart';

/// Procedimentos selecionaveis no formulario de agendamento (visao clinica).
const List<OpcaoModel> procedimentosMock = [
  OpcaoModel(id: 'pr1', label: 'Consulta'),
  OpcaoModel(id: 'pr2', label: 'Retorno'),
  OpcaoModel(id: 'pr3', label: 'Avaliação'),
  OpcaoModel(id: 'pr4', label: 'Limpeza'),
  OpcaoModel(id: 'pr5', label: 'Extração'),
  OpcaoModel(id: 'pr6', label: 'Canal'),
  OpcaoModel(id: 'pr7', label: 'Restauração'),
  OpcaoModel(id: 'pr8', label: 'Clareamento'),
  OpcaoModel(id: 'pr9', label: 'Ortodontia'),
  OpcaoModel(id: 'pr10', label: 'Implante'),
];

/// Convenios selecionaveis no formulario de agendamento.
const List<OpcaoModel> conveniosMock = [
  OpcaoModel(id: 'cv0', label: 'Particular'),
  OpcaoModel(id: 'cv1', label: 'Unimed'),
  OpcaoModel(id: 'cv2', label: 'Amil'),
  OpcaoModel(id: 'cv3', label: 'Bradesco Saúde'),
  OpcaoModel(id: 'cv4', label: 'SulAmérica'),
  OpcaoModel(id: 'cv5', label: 'Porto Seguro'),
  OpcaoModel(id: 'cv6', label: 'Hapvida'),
  OpcaoModel(id: 'cv7', label: 'NotreDame Intermédica'),
];

/// Agenda por data (visao clinica), indexada por "YYYY-MM-DD".
const Map<String, List<AgendaItemModel>> agendaPorDataMock = {
  '2026-05-11': [
    AgendaItemModel(
      time: '08:30',
      name: 'Beatriz Furtado',
      meta: 'Dr. Rafael · Consulta',
      status: AgendaStatus.confirmed,
      statusLabel: 'Confirmado',
    ),
    AgendaItemModel(
      time: '09:00',
      name: 'Henrique Sales',
      meta: 'Dra. Juliana · Retorno',
      status: AgendaStatus.confirmed,
      statusLabel: 'Confirmado',
    ),
    AgendaItemModel(
      time: '14:00',
      name: 'Tatiana Mendonça',
      meta: 'Dr. Marco · Avaliação',
      status: AgendaStatus.canceled,
      statusLabel: 'Cancelado',
    ),
  ],
  '2026-05-12': [
    AgendaItemModel(
      time: '09:00',
      name: 'Marina Vasconcelos',
      meta: 'Dr. Rafael · Consulta',
      status: AgendaStatus.confirmed,
      statusLabel: 'Confirmado',
    ),
    AgendaItemModel(
      time: '09:30',
      name: 'Pedro Henrique Lima',
      meta: 'Dra. Juliana · Retorno',
      status: AgendaStatus.inProgress,
      statusLabel: 'Em atendimento',
    ),
    AgendaItemModel(
      time: '10:00',
      name: 'Camila Souza',
      meta: 'Dr. Rafael · Consulta',
      status: AgendaStatus.confirmed,
      statusLabel: 'Confirmado',
    ),
    AgendaItemModel(
      time: '10:30',
      name: 'Diego Macêdo',
      meta: 'Dra. Juliana · Avaliação',
      status: AgendaStatus.pending,
      statusLabel: 'Aguardando',
    ),
    AgendaItemModel(
      time: '11:00',
      name: 'Ana Beatriz Carneiro',
      meta: 'Dr. Rafael · Consulta',
      status: AgendaStatus.canceled,
      statusLabel: 'Cancelado',
    ),
    AgendaItemModel(
      time: '11:30',
      name: 'Lucas Albuquerque',
      meta: 'Dra. Juliana · Retorno',
      status: AgendaStatus.confirmed,
      statusLabel: 'Confirmado',
    ),
    AgendaItemModel(
      time: '14:00',
      name: 'Fernanda Castro',
      meta: 'Dr. Marco · Consulta',
      status: AgendaStatus.confirmed,
      statusLabel: 'Confirmado',
    ),
    AgendaItemModel(
      time: '14:30',
      name: 'Bruno Aragão',
      meta: 'Dra. Patrícia · Retorno',
      status: AgendaStatus.pending,
      statusLabel: 'Aguardando',
    ),
    AgendaItemModel(
      time: '15:00',
      name: 'Letícia Oliveira',
      meta: 'Dr. Marco · Avaliação',
      status: AgendaStatus.confirmed,
      statusLabel: 'Confirmado',
    ),
  ],
  '2026-05-13': [
    AgendaItemModel(
      time: '08:00',
      name: 'Roberto Cavalcante',
      meta: 'Dr. Rafael · Consulta',
      status: AgendaStatus.confirmed,
      statusLabel: 'Confirmado',
    ),
    AgendaItemModel(
      time: '09:30',
      name: 'Mariana Pessoa',
      meta: 'Dra. Juliana · Consulta',
      status: AgendaStatus.confirmed,
      statusLabel: 'Confirmado',
    ),
    AgendaItemModel(
      time: '10:00',
      name: 'Eduardo Rolim',
      meta: 'Dr. Marco · Retorno',
      status: AgendaStatus.pending,
      statusLabel: 'Aguardando',
    ),
    AgendaItemModel(
      time: '11:00',
      name: 'Patrícia Nogueira',
      meta: 'Dra. Patrícia · Consulta',
      status: AgendaStatus.confirmed,
      statusLabel: 'Confirmado',
    ),
  ],
  '2026-05-14': [
    AgendaItemModel(
      time: '09:00',
      name: 'André Sampaio',
      meta: 'Dr. Rafael · Consulta',
      status: AgendaStatus.confirmed,
      statusLabel: 'Confirmado',
    ),
    AgendaItemModel(
      time: '15:00',
      name: 'Cláudia Ferreira',
      meta: 'Dra. Juliana · Avaliação',
      status: AgendaStatus.pending,
      statusLabel: 'Aguardando',
    ),
  ],
  '2026-05-15': [
    AgendaItemModel(
      time: '10:00',
      name: 'Vitor Holanda',
      meta: 'Dr. Marco · Consulta',
      status: AgendaStatus.confirmed,
      statusLabel: 'Confirmado',
    ),
  ],
  '2026-05-16': [],
  '2026-05-17': [],
};

/// Acoes de menu overflow disponiveis por status do agendamento.
const Map<AgendaStatus, List<AcaoModel>> acoesPorStatusMock = {
  AgendaStatus.confirmed: [
    AcaoModel(id: 'start', label: 'Iniciar atendimento', icon: 'play--filled'),
    AcaoModel(id: 'reschedule', label: 'Reagendar', icon: 'calendar'),
    AcaoModel(id: 'whatsapp', label: 'Enviar lembrete', icon: 'send--alt'),
    AcaoModel(divider: true),
    AcaoModel(
      id: 'cancel',
      label: 'Cancelar',
      icon: 'close--filled',
      danger: true,
    ),
  ],
  AgendaStatus.inProgress: [
    AcaoModel(
      id: 'finish',
      label: 'Finalizar atendimento',
      icon: 'checkmark--filled',
    ),
    AcaoModel(id: 'pause', label: 'Pausar', icon: 'pause'),
    AcaoModel(divider: true),
    AcaoModel(
      id: 'cancel',
      label: 'Cancelar',
      icon: 'close--filled',
      danger: true,
    ),
  ],
  AgendaStatus.pending: [
    AcaoModel(id: 'confirm', label: 'Confirmar', icon: 'checkmark--filled'),
    AcaoModel(id: 'whatsapp', label: 'Enviar lembrete', icon: 'send--alt'),
    AcaoModel(id: 'reschedule', label: 'Reagendar', icon: 'calendar'),
    AcaoModel(divider: true),
    AcaoModel(
      id: 'cancel',
      label: 'Cancelar',
      icon: 'close--filled',
      danger: true,
    ),
  ],
  AgendaStatus.canceled: [
    AcaoModel(id: 'reschedule', label: 'Reagendar', icon: 'calendar'),
    AcaoModel(divider: true),
    AcaoModel(
      id: 'remove',
      label: 'Remover da agenda',
      icon: 'trash-can',
      danger: true,
    ),
  ],
};
