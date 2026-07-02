/// Situacao de um item da agenda (visao clinica).
enum AgendaStatus { confirmed, pending, inProgress, canceled }

/// Acao de menu overflow por status (visao clinica da agenda).
class AcaoModel {
  final String? id;
  final String? label;
  final String? icon;
  final bool danger;
  final bool divider;

  const AcaoModel({
    this.id,
    this.label,
    this.icon,
    this.danger = false,
    this.divider = false,
  });

  factory AcaoModel.fromMap(Map<String, dynamic> map) {
    return AcaoModel(
      id: map['id'],
      label: map['label'],
      icon: map['icon'],
      danger: map['danger'] ?? false,
      divider: map['divider'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'label': label,
      'icon': icon,
      'danger': danger,
      'divider': divider,
    };
  }
}

/// Opcao simples de selecao (procedimento, convenio).
class OpcaoModel {
  final String id;
  final String label;

  const OpcaoModel({required this.id, required this.label});

  factory OpcaoModel.fromMap(Map<String, dynamic> map) {
    return OpcaoModel(id: map['id'] ?? '', label: map['label'] ?? '');
  }

  Map<String, dynamic> toMap() => {'id': id, 'label': label};
}

/// Item da agenda por data (visao clinica).
class AgendaItemModel {
  final String time;
  final String name;
  final String meta;
  final AgendaStatus status;
  final String statusLabel;

  const AgendaItemModel({
    required this.time,
    required this.name,
    required this.meta,
    required this.status,
    required this.statusLabel,
  });

  factory AgendaItemModel.fromMap(Map<String, dynamic> map) {
    return AgendaItemModel(
      time: map['time'] ?? '',
      name: map['name'] ?? '',
      meta: map['meta'] ?? '',
      status: AgendaStatus.values.byName(map['status'] ?? 'confirmed'),
      statusLabel: map['statusLabel'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'time': time,
      'name': name,
      'meta': meta,
      'status': status.name,
      'statusLabel': statusLabel,
    };
  }
}

/// Dados do formulario de novo/editar agendamento (visao clinica).
class AgendamentoModel {
  final String? id;
  final String date;
  final String time;
  final String professionalId;
  final String professionalLabel;
  final String patientId;
  final String patient;
  final AgendaStatus status;
  final String? procedureId;
  final String? procedureLabel;
  final String? convenioId;
  final String? convenioLabel;
  final String? notes;
  final bool sendNotification;

  const AgendamentoModel({
    this.id,
    required this.date,
    required this.time,
    this.professionalId = '',
    this.professionalLabel = '',
    this.patientId = '',
    this.patient = '',
    this.status = AgendaStatus.confirmed,
    this.procedureId,
    this.procedureLabel,
    this.convenioId,
    this.convenioLabel,
    this.notes,
    this.sendNotification = false,
  });

  factory AgendamentoModel.fromMap(Map<String, dynamic> map) {
    return AgendamentoModel(
      id: map['id'],
      date: map['date'] ?? '',
      time: map['time'] ?? '',
      professionalId: map['professionalId'] ?? '',
      professionalLabel: map['professionalLabel'] ?? '',
      patientId: map['patientId'] ?? '',
      patient: map['patient'] ?? '',
      status: AgendaStatus.values.byName(map['status'] ?? 'confirmed'),
      procedureId: map['procedureId'],
      procedureLabel: map['procedureLabel'],
      convenioId: map['convenioId'],
      convenioLabel: map['convenioLabel'],
      notes: map['notes'],
      sendNotification: map['sendNotification'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date,
      'time': time,
      'professionalId': professionalId,
      'professionalLabel': professionalLabel,
      'patientId': patientId,
      'patient': patient,
      'status': status.name,
      'procedureId': procedureId,
      'procedureLabel': procedureLabel,
      'convenioId': convenioId,
      'convenioLabel': convenioLabel,
      'notes': notes,
      'sendNotification': sendNotification,
    };
  }
}
