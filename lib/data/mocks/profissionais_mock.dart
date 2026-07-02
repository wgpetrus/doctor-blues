import '../models/profissional_model.dart';

/// Profissionais cadastrados (dados clinicos).
const List<ProfissionalModel> profissionaisMock = [
  ProfissionalModel(
    id: '1',
    name: 'Dr. Rafael Tavares',
    specialty: 'Clínica Geral',
    phone: '(85) 99812-4421',
    email: 'rafael.tavares@clinica.com',
    crm: 'CRM/CE 12345',
  ),
  ProfissionalModel(
    id: '2',
    name: 'Dra. Juliana Andrade',
    specialty: 'Pediatria',
    phone: '(85) 99441-2087',
    email: 'juliana.andrade@clinica.com',
    crm: 'CRM/CE 23456',
  ),
  ProfissionalModel(
    id: '3',
    name: 'Dr. Marco Cavalcante',
    specialty: 'Ortopedia',
    phone: '(85) 98876-3320',
    email: 'marco.cavalcante@clinica.com',
    crm: 'CRM/CE 34567',
  ),
  ProfissionalModel(
    id: '4',
    name: 'Dra. Patrícia Vasconcelos',
    specialty: 'Dermatologia',
    phone: '(85) 99203-7714',
    email: 'patricia.vasconcelos@clinica.com',
    crm: 'CRM/CE 45678',
  ),
];

/// Profissionais recomendados exibidos no Dashboard (Explorar).
const List<ProfissionalRecomendadoModel> profissionaisRecomendadosMock = [
  ProfissionalRecomendadoModel(
    id: '1',
    name: 'Dr. Rafael Tavares',
    role: 'Clínico Geral',
    rating: 5.0,
    reviews: 42,
    telehealth: true,
    photo: 'https://randomuser.me/api/portraits/men/32.jpg',
  ),
  ProfissionalRecomendadoModel(
    id: '2',
    name: 'Dra. Juliana Andrade',
    role: 'Pediatra',
    rating: 4.9,
    reviews: 31,
    telehealth: true,
    photo: 'https://randomuser.me/api/portraits/women/44.jpg',
  ),
  ProfissionalRecomendadoModel(
    id: '4',
    name: 'Dra. Patrícia Vasconcelos',
    role: 'Dermatologista',
    rating: 4.8,
    reviews: 27,
    telehealth: false,
    photo: 'https://randomuser.me/api/portraits/women/68.jpg',
  ),
  ProfissionalRecomendadoModel(
    id: '3',
    name: 'Dr. Marco Cavalcante',
    role: 'Ortopedista',
    rating: 4.7,
    reviews: 18,
    telehealth: true,
    photo: 'https://randomuser.me/api/portraits/men/75.jpg',
  ),
  ProfissionalRecomendadoModel(
    id: '5',
    name: 'Dra. Beatriz Nogueira',
    role: 'Ginecologista',
    rating: 5.0,
    reviews: 12,
    telehealth: true,
    photo: 'https://randomuser.me/api/portraits/women/12.jpg',
  ),
];
