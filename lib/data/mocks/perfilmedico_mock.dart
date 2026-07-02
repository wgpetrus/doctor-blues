import '../models/perfilmedico_model.dart';

/// Perfis publicos dos medicos, indexados por id (usados no agendamento).
/// Os ids p1..p5 vem dos resultados da busca; 1..5 dos recomendados no Dashboard.
const Map<String, PerfilMedicoModel> perfilMedicoMock = {
  'p1': PerfilMedicoModel(
    id: 'p1',
    bio:
        'Especialista em ortopedia com foco em lesões esportivas e reabilitação. Atende adultos e atletas amadores, com abordagem conservadora sempre que possível.',
    acceptingNewPatients: true,
    waitTimeRating: 4.9,
    bedsideRating: 5.0,
    locations: [
      LocalMedicoModel(
        label: 'Consultório Aldeota',
        address: 'Av. Santos Dumont, 1500 · Aldeota, Fortaleza',
      ),
      LocalMedicoModel(
        label: 'Consultório Meireles',
        address: 'R. Barbosa de Freitas, 210 · Meireles, Fortaleza',
      ),
    ],
    insurances: [
      ConvenioMedicoModel(id: 'i1', name: 'Amil'),
      ConvenioMedicoModel(id: 'i2', name: 'Bradesco Saúde'),
      ConvenioMedicoModel(id: 'i3', name: 'SulAmérica'),
      ConvenioMedicoModel(id: 'i4', name: 'Unimed'),
      ConvenioMedicoModel(id: 'i5', name: 'NotreDame Intermédica'),
    ],
    insuranceConfirmedPct: 99,
    education: [
      'Medicina — Universidade Federal do Ceará',
      'Residência em Ortopedia e Traumatologia — Hospital das Clínicas (USP)',
      'Fellowship em Medicina do Esporte — Dartmouth College',
    ],
    practiceNames: ['Centro de Ortopedia e Esporte'],
    hospitalAffiliations: ['Hospital São Carlos', 'Hospital Monte Klinikum'],
    boardCertifications: [
      'Sociedade Brasileira de Ortopedia e Traumatologia',
      'Sociedade Brasileira de Medicina do Exercício e do Esporte',
    ],
    languages: ['Português', 'Inglês'],
    photoCount: 6,
    slots: [
      GrupoHorarioModel(
        date: 'Qui, 8 fev',
        times: ['10:30', '11:15', '13:00', '14:00', '16:00'],
      ),
      GrupoHorarioModel(
        date: 'Seg, 12 fev',
        times: ['10:30', '11:15', '14:00', '16:00'],
      ),
      GrupoHorarioModel(
        date: 'Ter, 13 fev',
        times: ['10:30', '11:15', '13:00', '14:00', '16:00'],
      ),
    ],
    reviews: [
      AvaliacaoModel(
        author: 'Dana F.',
        date: '12/12/2025',
        rating: 5,
        comment:
            'Experiência ótima! Equipe atenciosa e consulta bem detalhada. Recomendo muito.',
        verified: true,
      ),
      AvaliacaoModel(
        author: 'Renato M.',
        date: '02/12/2025',
        rating: 5,
        comment: 'Explicou tudo com calma e o tempo de espera foi mínimo.',
        verified: true,
      ),
      AvaliacaoModel(
        author: 'Camila S.',
        date: '20/11/2025',
        rating: 4,
        comment: 'Bom atendimento, só achei o consultório um pouco apertado.',
        verified: false,
      ),
      AvaliacaoModel(
        author: 'Pedro L.',
        date: '05/11/2025',
        rating: 5,
        comment: 'Já é a terceira vez que consulto e sempre saio satisfeito.',
        verified: true,
      ),
    ],
  ),
  'p2': PerfilMedicoModel(
    id: 'p2',
    bio:
        'Médico especializado em medicina esportiva, com experiência em acompanhamento de atletas de alto rendimento e reabilitação pós-lesão.',
    acceptingNewPatients: true,
    waitTimeRating: 5.0,
    bedsideRating: 5.0,
    locations: [
      LocalMedicoModel(
        label: 'Consultório Meireles',
        address: 'R. Barbosa de Freitas, 900 · Meireles, Fortaleza',
      ),
    ],
    insurances: [
      ConvenioMedicoModel(id: 'i1', name: 'Amil'),
      ConvenioMedicoModel(id: 'i2', name: 'Hapvida'),
      ConvenioMedicoModel(id: 'i3', name: 'Unimed'),
    ],
    insuranceConfirmedPct: 97,
    education: [
      'Medicina — Universidade de Fortaleza',
      'Residência em Medicina do Esporte — Universidade Federal de São Paulo',
    ],
    practiceNames: ['Clínica de Medicina Esportiva Meireles'],
    hospitalAffiliations: ['Hospital Geral de Fortaleza'],
    boardCertifications: [
      'Sociedade Brasileira de Medicina do Exercício e do Esporte',
    ],
    languages: ['Português', 'Espanhol'],
    photoCount: 4,
    slots: [
      GrupoHorarioModel(
        date: 'Qui, 8 fev',
        times: ['08:00', '09:30', '11:00', '15:00', '17:00'],
      ),
      GrupoHorarioModel(date: 'Sex, 9 fev', times: ['08:00', '10:00']),
      GrupoHorarioModel(
        date: 'Ter, 13 fev',
        times: ['08:00', '09:30', '11:00', '15:00', '17:00'],
      ),
    ],
    reviews: [
      AvaliacaoModel(
        author: 'Bruna K.',
        date: '18/12/2025',
        rating: 5,
        comment:
            'Atendimento por vídeo funcionou perfeitamente, muito prático.',
        verified: true,
      ),
      AvaliacaoModel(
        author: 'Igor T.',
        date: '01/12/2025',
        rating: 5,
        comment: 'Excelente profissional, resolveu meu problema rapidamente.',
        verified: true,
      ),
    ],
  ),
  'p3': PerfilMedicoModel(
    id: 'p3',
    bio:
        'Ortopedista com atuação em cirurgia de joelho e quadril, priorizando tratamentos minimamente invasivos.',
    acceptingNewPatients: true,
    waitTimeRating: 4.8,
    bedsideRating: 4.9,
    locations: [
      LocalMedicoModel(
        label: 'Consultório Aldeota',
        address: 'Av. Dom Luís, 300 · Aldeota, Fortaleza',
      ),
    ],
    insurances: [
      ConvenioMedicoModel(id: 'i1', name: 'Bradesco Saúde'),
      ConvenioMedicoModel(id: 'i2', name: 'SulAmérica'),
      ConvenioMedicoModel(id: 'i3', name: 'Unimed'),
      ConvenioMedicoModel(id: 'i4', name: 'Cassi'),
    ],
    insuranceConfirmedPct: 98,
    education: [
      'Medicina — Universidade Federal do Ceará',
      'Residência em Ortopedia e Traumatologia — Hospital Geral de Fortaleza',
    ],
    practiceNames: ['Centro de Ortopedia Dom Luís'],
    hospitalAffiliations: ['Hospital Monte Klinikum'],
    boardCertifications: ['Sociedade Brasileira de Ortopedia e Traumatologia'],
    languages: ['Português'],
    photoCount: 3,
    slots: [
      GrupoHorarioModel(date: 'Qui, 8 fev', times: ['09:00', '10:00', '13:30']),
      GrupoHorarioModel(date: 'Sex, 9 fev', times: ['09:00', '11:00']),
      GrupoHorarioModel(
        date: 'Seg, 12 fev',
        times: ['09:00', '10:00', '13:30', '15:00'],
      ),
    ],
    reviews: [
      AvaliacaoModel(
        author: 'Fernanda C.',
        date: '22/12/2025',
        rating: 5,
        comment:
            'Muito atencioso e explicou todo o pós-operatório com clareza.',
        verified: true,
      ),
      AvaliacaoModel(
        author: 'Lucas A.',
        date: '10/12/2025',
        rating: 5,
        comment: 'Recomendo, atendimento rápido e eficiente.',
        verified: true,
      ),
    ],
  ),
  'p4': PerfilMedicoModel(
    id: 'p4',
    bio:
        'Fisioterapeuta com foco em reabilitação ortopédica e recuperação funcional pós-cirúrgica.',
    acceptingNewPatients: true,
    waitTimeRating: 4.7,
    bedsideRating: 4.9,
    locations: [
      LocalMedicoModel(
        label: 'Consultório Meireles',
        address: 'R. Monsenhor Bruno, 1200 · Meireles, Fortaleza',
      ),
    ],
    insurances: [
      ConvenioMedicoModel(id: 'i1', name: 'Amil'),
      ConvenioMedicoModel(id: 'i2', name: 'Hapvida'),
    ],
    insuranceConfirmedPct: 95,
    education: [
      'Fisioterapia — Universidade de Fortaleza',
      'Especialização em Fisioterapia Ortopédica e Esportiva',
    ],
    practiceNames: ['Studio de Reabilitação Monsenhor Bruno'],
    hospitalAffiliations: [],
    boardCertifications: [
      'Conselho Regional de Fisioterapia e Terapia Ocupacional',
    ],
    languages: ['Português', 'Inglês'],
    photoCount: 5,
    slots: [
      GrupoHorarioModel(
        date: 'Sex, 9 fev',
        times: ['08:00', '09:00', '10:00', '16:00'],
      ),
      GrupoHorarioModel(date: 'Sáb, 10 fev', times: ['08:00', '09:00']),
    ],
    reviews: [
      AvaliacaoModel(
        author: 'Marina V.',
        date: '15/12/2025',
        rating: 5,
        comment:
            'Sessões muito bem conduzidas, evolução visível a cada semana.',
        verified: true,
      ),
      AvaliacaoModel(
        author: 'Diego M.',
        date: '03/12/2025',
        rating: 4,
        comment: 'Ótimo profissional, só a agenda é um pouco concorrida.',
        verified: false,
      ),
    ],
  ),
  'p5': PerfilMedicoModel(
    id: 'p5',
    bio:
        'Ortopedista clínico-geral, com atendimento humanizado voltado a lesões do dia a dia e acompanhamento contínuo.',
    acceptingNewPatients: true,
    waitTimeRating: 4.6,
    bedsideRating: 4.8,
    locations: [
      LocalMedicoModel(
        label: 'Consultório Edson Queiroz',
        address: 'Av. Washington Soares, 800 · Edson Queiroz, Fortaleza',
      ),
    ],
    insurances: [
      ConvenioMedicoModel(id: 'i1', name: 'Unimed'),
      ConvenioMedicoModel(id: 'i2', name: 'SulAmérica'),
    ],
    insuranceConfirmedPct: 96,
    education: [
      'Medicina — Unichristus',
      'Residência em Ortopedia e Traumatologia — Hospital Geral de Fortaleza',
    ],
    practiceNames: ['Clínica Washington Soares'],
    hospitalAffiliations: ['Hospital Geral de Fortaleza'],
    boardCertifications: ['Sociedade Brasileira de Ortopedia e Traumatologia'],
    languages: ['Português'],
    photoCount: 2,
    slots: [
      GrupoHorarioModel(date: 'Qui, 8 fev', times: ['10:00', '14:00']),
      GrupoHorarioModel(
        date: 'Sáb, 10 fev',
        times: ['09:00', '10:00', '11:00', '15:00', '16:00'],
      ),
      GrupoHorarioModel(date: 'Dom, 11 fev', times: ['09:00']),
    ],
    reviews: [
      AvaliacaoModel(
        author: 'Letícia O.',
        date: '28/11/2025',
        rating: 5,
        comment: 'Consulta tranquila e explicações bem claras.',
        verified: true,
      ),
      AvaliacaoModel(
        author: 'Bruno A.',
        date: '14/11/2025',
        rating: 4,
        comment: 'Bom médico, recomendo para dores no dia a dia.',
        verified: true,
      ),
    ],
  ),
  '1': PerfilMedicoModel(
    id: '1',
    bio:
        'Clínico geral com atendimento humanizado, focado em prevenção e acompanhamento contínuo da saúde do paciente.',
    acceptingNewPatients: true,
    waitTimeRating: 4.9,
    bedsideRating: 5.0,
    locations: [
      LocalMedicoModel(
        label: 'Consultório Aldeota',
        address: 'Av. Santos Dumont, 1200 · Aldeota, Fortaleza',
      ),
    ],
    insurances: [
      ConvenioMedicoModel(id: 'i1', name: 'Amil'),
      ConvenioMedicoModel(id: 'i2', name: 'Unimed'),
      ConvenioMedicoModel(id: 'i3', name: 'Bradesco Saúde'),
    ],
    insuranceConfirmedPct: 98,
    education: [
      'Medicina — Universidade Federal do Ceará',
      'Residência em Clínica Médica — Hospital Geral de Fortaleza',
    ],
    practiceNames: ['Clínica Geral Aldeota'],
    hospitalAffiliations: ['Hospital São Carlos'],
    boardCertifications: ['Sociedade Brasileira de Clínica Médica'],
    languages: ['Português', 'Inglês'],
    photoCount: 4,
    slots: [
      GrupoHorarioModel(date: 'Qui, 8 fev', times: ['09:00', '10:00', '14:00']),
      GrupoHorarioModel(date: 'Sex, 9 fev', times: ['09:00', '11:00', '15:00']),
    ],
    reviews: [
      AvaliacaoModel(
        author: 'Marina V.',
        date: '10/12/2025',
        rating: 5,
        comment:
            'Atendimento excelente, muito atencioso e explicou tudo direitinho.',
        verified: true,
      ),
      AvaliacaoModel(
        author: 'Pedro L.',
        date: '28/11/2025',
        rating: 5,
        comment: 'Sempre consulto com ele, recomendo muito.',
        verified: true,
      ),
    ],
  ),
  '2': PerfilMedicoModel(
    id: '2',
    bio:
        'Pediatra dedicada ao acompanhamento do crescimento e desenvolvimento infantil, do recém-nascido à adolescência.',
    acceptingNewPatients: true,
    waitTimeRating: 4.8,
    bedsideRating: 5.0,
    locations: [
      LocalMedicoModel(
        label: 'Consultório Meireles',
        address: 'R. Barbosa de Freitas, 450 · Meireles, Fortaleza',
      ),
    ],
    insurances: [
      ConvenioMedicoModel(id: 'i1', name: 'Hapvida'),
      ConvenioMedicoModel(id: 'i2', name: 'Unimed'),
    ],
    insuranceConfirmedPct: 97,
    education: [
      'Medicina — Universidade de Fortaleza',
      'Residência em Pediatria — Hospital Infantil Albert Sabin',
    ],
    practiceNames: ['Clínica Pediátrica Meireles'],
    hospitalAffiliations: ['Hospital Infantil Albert Sabin'],
    boardCertifications: ['Sociedade Brasileira de Pediatria'],
    languages: ['Português'],
    photoCount: 3,
    slots: [
      GrupoHorarioModel(date: 'Qui, 8 fev', times: ['08:30', '09:30', '13:00']),
      GrupoHorarioModel(
        date: 'Seg, 12 fev',
        times: ['08:30', '09:30', '10:30'],
      ),
    ],
    reviews: [
      AvaliacaoModel(
        author: 'Camila S.',
        date: '05/12/2025',
        rating: 5,
        comment: 'Ótima com crianças, minha filha adorou a consulta.',
        verified: true,
      ),
      AvaliacaoModel(
        author: 'Diego M.',
        date: '19/11/2025',
        rating: 5,
        comment: 'Muito atenciosa e paciente com os pequenos.',
        verified: true,
      ),
    ],
  ),
  '3': PerfilMedicoModel(
    id: '3',
    bio:
        'Ortopedista com experiência em traumatologia e tratamento de lesões articulares e musculares.',
    acceptingNewPatients: true,
    waitTimeRating: 4.6,
    bedsideRating: 4.7,
    locations: [
      LocalMedicoModel(
        label: 'Consultório Centro',
        address: 'R. Major Facundo, 500 · Centro, Fortaleza',
      ),
    ],
    insurances: [
      ConvenioMedicoModel(id: 'i1', name: 'SulAmérica'),
      ConvenioMedicoModel(id: 'i2', name: 'Bradesco Saúde'),
    ],
    insuranceConfirmedPct: 95,
    education: [
      'Medicina — Unichristus',
      'Residência em Ortopedia e Traumatologia — Hospital Geral de Fortaleza',
    ],
    practiceNames: ['Clínica Ortopédica Centro'],
    hospitalAffiliations: ['Hospital Geral de Fortaleza'],
    boardCertifications: ['Sociedade Brasileira de Ortopedia e Traumatologia'],
    languages: ['Português'],
    photoCount: 2,
    slots: [
      GrupoHorarioModel(date: 'Sex, 9 fev', times: ['10:00', '11:00']),
      GrupoHorarioModel(
        date: 'Ter, 13 fev',
        times: ['10:00', '11:00', '16:00'],
      ),
    ],
    reviews: [
      AvaliacaoModel(
        author: 'Fernanda C.',
        date: '02/12/2025',
        rating: 5,
        comment: 'Resolveu meu problema no joelho rapidamente.',
        verified: true,
      ),
      AvaliacaoModel(
        author: 'Bruno A.',
        date: '15/11/2025',
        rating: 4,
        comment: 'Bom atendimento, um pouco de espera.',
        verified: false,
      ),
    ],
  ),
  '4': PerfilMedicoModel(
    id: '4',
    bio:
        'Dermatologista com atuação em dermatologia clínica e estética, com foco em cuidados personalizados.',
    acceptingNewPatients: false,
    waitTimeRating: 4.9,
    bedsideRating: 4.9,
    locations: [
      LocalMedicoModel(
        label: 'Consultório Aldeota',
        address: 'Av. Santos Dumont, 2200 · Aldeota, Fortaleza',
      ),
    ],
    insurances: [
      ConvenioMedicoModel(id: 'i1', name: 'Amil'),
      ConvenioMedicoModel(id: 'i2', name: 'SulAmérica'),
    ],
    insuranceConfirmedPct: 96,
    education: [
      'Medicina — Universidade Federal do Ceará',
      'Residência em Dermatologia — Hospital das Clínicas (USP)',
    ],
    practiceNames: ['Clínica Dermatológica Aldeota'],
    hospitalAffiliations: [],
    boardCertifications: ['Sociedade Brasileira de Dermatologia'],
    languages: ['Português', 'Inglês'],
    photoCount: 5,
    slots: [
      GrupoHorarioModel(date: 'Seg, 12 fev', times: ['14:00', '15:00']),
      GrupoHorarioModel(date: 'Qua, 14 fev', times: ['09:00', '10:00']),
    ],
    reviews: [
      AvaliacaoModel(
        author: 'Letícia O.',
        date: '22/11/2025',
        rating: 5,
        comment:
            'Tratamento excelente, pele muito melhor depois de algumas sessões.',
        verified: true,
      ),
      AvaliacaoModel(
        author: 'Renato M.',
        date: '08/11/2025',
        rating: 5,
        comment: 'Profissional muito cuidadosa e atenciosa.',
        verified: true,
      ),
    ],
  ),
  '5': PerfilMedicoModel(
    id: '5',
    bio:
        'Ginecologista com abordagem acolhedora, dedicada à saúde da mulher em todas as fases da vida.',
    acceptingNewPatients: true,
    waitTimeRating: 5.0,
    bedsideRating: 5.0,
    locations: [
      LocalMedicoModel(
        label: 'Consultório Cocó',
        address: 'Av. Rogaciano Leite, 800 · Cocó, Fortaleza',
      ),
    ],
    insurances: [
      ConvenioMedicoModel(id: 'i1', name: 'Unimed'),
      ConvenioMedicoModel(id: 'i2', name: 'Hapvida'),
      ConvenioMedicoModel(id: 'i3', name: 'NotreDame Intermédica'),
    ],
    insuranceConfirmedPct: 99,
    education: [
      'Medicina — Universidade Federal do Ceará',
      'Residência em Ginecologia e Obstetrícia — Maternidade Escola Assis Chateaubriand',
    ],
    practiceNames: ['Clínica da Mulher Cocó'],
    hospitalAffiliations: ['Maternidade Escola Assis Chateaubriand'],
    boardCertifications: ['Federação Brasileira de Ginecologia e Obstetrícia'],
    languages: ['Português', 'Espanhol'],
    photoCount: 4,
    slots: [
      GrupoHorarioModel(
        date: 'Qui, 8 fev',
        times: ['09:00', '10:00', '11:00', '15:00'],
      ),
      GrupoHorarioModel(date: 'Sex, 9 fev', times: ['09:00', '14:00']),
    ],
    reviews: [
      AvaliacaoModel(
        author: 'Ana B.',
        date: '18/12/2025',
        rating: 5,
        comment: 'Consulta muito acolhedora, me senti super à vontade.',
        verified: true,
      ),
      AvaliacaoModel(
        author: 'Camila S.',
        date: '30/11/2025',
        rating: 5,
        comment: 'Excelente profissional, super recomendo.',
        verified: true,
      ),
    ],
  ),
};
