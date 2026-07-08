/// Consultorio/endereco de atendimento do medico.
class LocalMedicoModel {
  final String label;
  final String address;

  const LocalMedicoModel({required this.label, required this.address});

  factory LocalMedicoModel.fromMap(Map<String, dynamic> map) {
    return LocalMedicoModel(
      label: map['label'] ?? '',
      address: map['address'] ?? '',
    );
  }

  Map<String, dynamic> toMap() => {'label': label, 'address': address};
}

/// Convenio aceito pelo medico.
class ConvenioMedicoModel {
  final String id;
  final String name;

  const ConvenioMedicoModel({required this.id, required this.name});

  factory ConvenioMedicoModel.fromMap(Map<String, dynamic> map) {
    return ConvenioMedicoModel(id: map['id'] ?? '', name: map['name'] ?? '');
  }

  Map<String, dynamic> toMap() => {'id': id, 'name': name};
}

/// Grupo de horarios disponiveis em uma data.
class GrupoHorarioModel {
  final String date;
  final List<String> times;

  const GrupoHorarioModel({required this.date, required this.times});

  factory GrupoHorarioModel.fromMap(Map<String, dynamic> map) {
    return GrupoHorarioModel(
      date: map['date'] ?? '',
      times: List<String>.from(map['times'] ?? const []),
    );
  }

  Map<String, dynamic> toMap() => {'date': date, 'times': times};
}

/// Avaliacao de um paciente sobre o medico.
class AvaliacaoModel {
  final String author;
  final String date;
  final double rating;
  final String comment;
  final bool verified;

  const AvaliacaoModel({
    required this.author,
    required this.date,
    required this.rating,
    required this.comment,
    required this.verified,
  });

  factory AvaliacaoModel.fromMap(Map<String, dynamic> map) {
    return AvaliacaoModel(
      author: map['author'] ?? '',
      date: map['date'] ?? '',
      rating: (map['rating'] ?? 0).toDouble(),
      comment: map['comment'] ?? '',
      verified: map['verified'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'author': author,
      'date': date,
      'rating': rating,
      'comment': comment,
      'verified': verified,
    };
  }
}

/// Resumo público do médico exibido no hero da tela de detalhes.
class MedicoResumoModel {
  final String id;
  final String name;
  final String role;
  final String address;
  final double rating;
  final int reviews;
  final String photo;
  final bool telehealth;

  const MedicoResumoModel({
    required this.id,
    required this.name,
    required this.role,
    required this.address,
    required this.rating,
    required this.reviews,
    required this.photo,
    this.telehealth = false,
  });

  factory MedicoResumoModel.fromMap(Map<String, dynamic> map) {
    return MedicoResumoModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      role: map['role'] ?? '',
      address: map['address'] ?? '',
      rating: (map['rating'] ?? 0).toDouble(),
      reviews: map['reviews'] ?? 0,
      photo: map['photo'] ?? '',
      telehealth: map['telehealth'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'role': role,
      'address': address,
      'rating': rating,
      'reviews': reviews,
      'photo': photo,
      'telehealth': telehealth,
    };
  }
}

/// Perfil publico do medico (tela de agendamento do paciente).
class MedicoModel {
  final String id;
  final String bio;
  final bool acceptingNewPatients;
  final double waitTimeRating;
  final double bedsideRating;
  final List<LocalMedicoModel> locations;
  final List<ConvenioMedicoModel> insurances;
  final int insuranceConfirmedPct;
  final List<String> education;
  final List<String> practiceNames;
  final List<String> hospitalAffiliations;
  final List<String> boardCertifications;
  final List<String> languages;
  final int photoCount;
  final List<GrupoHorarioModel> slots;
  final List<AvaliacaoModel> reviews;

  const MedicoModel({
    required this.id,
    required this.bio,
    required this.acceptingNewPatients,
    required this.waitTimeRating,
    required this.bedsideRating,
    required this.locations,
    required this.insurances,
    required this.insuranceConfirmedPct,
    required this.education,
    required this.practiceNames,
    required this.hospitalAffiliations,
    required this.boardCertifications,
    required this.languages,
    required this.photoCount,
    required this.slots,
    required this.reviews,
  });

  factory MedicoModel.fromMap(Map<String, dynamic> map) {
    return MedicoModel(
      id: map['id'] ?? '',
      bio: map['bio'] ?? '',
      acceptingNewPatients: map['acceptingNewPatients'] ?? false,
      waitTimeRating: (map['waitTimeRating'] ?? 0).toDouble(),
      bedsideRating: (map['bedsideRating'] ?? 0).toDouble(),
      locations: (map['locations'] as List? ?? const [])
          .map((e) => LocalMedicoModel.fromMap(e))
          .toList(),
      insurances: (map['insurances'] as List? ?? const [])
          .map((e) => ConvenioMedicoModel.fromMap(e))
          .toList(),
      insuranceConfirmedPct: map['insuranceConfirmedPct'] ?? 0,
      education: List<String>.from(map['education'] ?? const []),
      practiceNames: List<String>.from(map['practiceNames'] ?? const []),
      hospitalAffiliations: List<String>.from(
        map['hospitalAffiliations'] ?? const [],
      ),
      boardCertifications: List<String>.from(
        map['boardCertifications'] ?? const [],
      ),
      languages: List<String>.from(map['languages'] ?? const []),
      photoCount: map['photoCount'] ?? 0,
      slots: (map['slots'] as List? ?? const [])
          .map((e) => GrupoHorarioModel.fromMap(e))
          .toList(),
      reviews: (map['reviews'] as List? ?? const [])
          .map((e) => AvaliacaoModel.fromMap(e))
          .toList(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'bio': bio,
      'acceptingNewPatients': acceptingNewPatients,
      'waitTimeRating': waitTimeRating,
      'bedsideRating': bedsideRating,
      'locations': locations.map((e) => e.toMap()).toList(),
      'insurances': insurances.map((e) => e.toMap()).toList(),
      'insuranceConfirmedPct': insuranceConfirmedPct,
      'education': education,
      'practiceNames': practiceNames,
      'hospitalAffiliations': hospitalAffiliations,
      'boardCertifications': boardCertifications,
      'languages': languages,
      'photoCount': photoCount,
      'slots': slots.map((e) => e.toMap()).toList(),
      'reviews': reviews.map((e) => e.toMap()).toList(),
    };
  }
}
