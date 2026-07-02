/// Situacao de uma prescricao.
enum PrescricaoStatus { ativa, expirada, suspensa }

/// Prescricao de medicamento exibida na aba Prescricoes.
class PrescricaoModel {
  final String id;
  final String medication;
  final PrescricaoStatus status;
  final String dosage;
  final String frequency;
  final String? duration;
  final String? professional;
  final String? specialty;
  final String issuedAt;
  final String? expiresAt;
  final String? notes;

  const PrescricaoModel({
    required this.id,
    required this.medication,
    required this.status,
    required this.dosage,
    required this.frequency,
    this.duration,
    this.professional,
    this.specialty,
    required this.issuedAt,
    this.expiresAt,
    this.notes,
  });

  factory PrescricaoModel.fromMap(Map<String, dynamic> map) {
    return PrescricaoModel(
      id: map['id'] ?? '',
      medication: map['medication'] ?? '',
      status: PrescricaoStatus.values.byName(map['status'] ?? 'ativa'),
      dosage: map['dosage'] ?? '',
      frequency: map['frequency'] ?? '',
      duration: map['duration'],
      professional: map['professional'],
      specialty: map['specialty'],
      issuedAt: map['issuedAt'] ?? '',
      expiresAt: map['expiresAt'],
      notes: map['notes'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'medication': medication,
      'status': status.name,
      'dosage': dosage,
      'frequency': frequency,
      'duration': duration,
      'professional': professional,
      'specialty': specialty,
      'issuedAt': issuedAt,
      'expiresAt': expiresAt,
      'notes': notes,
    };
  }
}
