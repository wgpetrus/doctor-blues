import '../../features/core/medico/medico_model.dart';

/// Profissionais recomendados exibidos no Dashboard (Explorar).
const List<MedicoCardModel> profissionaisRecomendadosMock = [
  MedicoCardModel(
    id: '1',
    nome: 'Dr. Rafael Tavares',
    especialidade: 'Clínico Geral',
    nota: 5.0,
    total_avaliacoes: 42,
    telemedicina: true,
    foto: 'https://randomuser.me/api/portraits/men/32.jpg',
  ),
  MedicoCardModel(
    id: '2',
    nome: 'Dra. Juliana Andrade',
    especialidade: 'Pediatra',
    nota: 4.9,
    total_avaliacoes: 31,
    telemedicina: true,
    foto: 'https://randomuser.me/api/portraits/women/44.jpg',
  ),
  MedicoCardModel(
    id: '4',
    nome: 'Dra. Patrícia Vasconcelos',
    especialidade: 'Dermatologista',
    nota: 4.8,
    total_avaliacoes: 27,
    telemedicina: false,
    foto: 'https://randomuser.me/api/portraits/women/68.jpg',
  ),
  MedicoCardModel(
    id: '3',
    nome: 'Dr. Marco Cavalcante',
    especialidade: 'Ortopedista',
    nota: 4.7,
    total_avaliacoes: 18,
    telemedicina: true,
    foto: 'https://randomuser.me/api/portraits/men/75.jpg',
  ),
  MedicoCardModel(
    id: '5',
    nome: 'Dra. Beatriz Nogueira',
    especialidade: 'Ginecologista',
    nota: 5.0,
    total_avaliacoes: 12,
    telemedicina: true,
    foto: 'https://randomuser.me/api/portraits/women/12.jpg',
  ),
];
