import '../../features/core/medico/medico_model.dart';

/// Perfis publicos dos medicos, indexados por id (usados no agendamento).
/// Os ids p1..p5 vem dos resultados da busca; 1..5 dos recomendados no Dashboard.
const Map<String, MedicoModel> medicoMock = {
  'p1': MedicoModel(
    id: 'p1',
    bio:
        'Especialista em ortopedia com foco em lesões esportivas e reabilitação. Atende adultos e atletas amadores, com abordagem conservadora sempre que possível.',
    aceita_novos: true,
    nota_espera: 4.9,
    nota_atendimento: 5.0,
    consultorios: [
      ConsultorioModel(
        label: 'Consultório Aldeota',
        endereco: 'Av. Santos Dumont, 1500 · Aldeota, Fortaleza',
      ),
      ConsultorioModel(
        label: 'Consultório Meireles',
        endereco: 'R. Barbosa de Freitas, 210 · Meireles, Fortaleza',
      ),
    ],
    convenios: [
      ConvenioModel(id: 'i1', nome: 'Amil'),
      ConvenioModel(id: 'i2', nome: 'Bradesco Saúde'),
      ConvenioModel(id: 'i3', nome: 'SulAmérica'),
      ConvenioModel(id: 'i4', nome: 'Unimed'),
      ConvenioModel(id: 'i5', nome: 'NotreDame Intermédica'),
    ],
    percentual_convenio: 99,
    formacao: [
      'Medicina — Universidade Federal do Ceará',
      'Residência em Ortopedia e Traumatologia — Hospital das Clínicas (USP)',
      'Fellowship em Medicina do Esporte — Dartmouth College',
    ],
    nomes_clinica: ['Centro de Ortopedia e Esporte'],
    afiliacoes: ['Hospital São Carlos', 'Hospital Monte Klinikum'],
    certificacoes: [
      'Sociedade Brasileira de Ortopedia e Traumatologia',
      'Sociedade Brasileira de Medicina do Exercício e do Esporte',
    ],
    idiomas: ['Português', 'Inglês'],
    total_fotos: 6,
    horarios: [
      GrupoHorarioModel(
        data: 'Qui, 8 fev',
        horarios: ['10:30', '11:15', '13:00', '14:00', '16:00'],
      ),
      GrupoHorarioModel(
        data: 'Seg, 12 fev',
        horarios: ['10:30', '11:15', '14:00', '16:00'],
      ),
      GrupoHorarioModel(
        data: 'Ter, 13 fev',
        horarios: ['10:30', '11:15', '13:00', '14:00', '16:00'],
      ),
    ],
    avaliacoes: [
      ReviewMedicoModel(
        autor: 'Dana F.',
        data: '12/12/2025',
        nota: 5,
        comentario:
            'Experiência ótima! Equipe atenciosa e consulta bem detalhada. Recomendo muito.',
        verificada: true,
      ),
      ReviewMedicoModel(
        autor: 'Renato M.',
        data: '02/12/2025',
        nota: 5,
        comentario: 'Explicou tudo com calma e o tempo de espera foi mínimo.',
        verificada: true,
      ),
      ReviewMedicoModel(
        autor: 'Camila S.',
        data: '20/11/2025',
        nota: 4,
        comentario:
            'Bom atendimento, só achei o consultório um pouco apertado.',
        verificada: false,
      ),
      ReviewMedicoModel(
        autor: 'Pedro L.',
        data: '05/11/2025',
        nota: 5,
        comentario:
            'Já é a terceira vez que consulto e sempre saio satisfeito.',
        verificada: true,
      ),
    ],
  ),
  'p2': MedicoModel(
    id: 'p2',
    bio:
        'Médico especializado em medicina esportiva, com experiência em acompanhamento de atletas de alto rendimento e reabilitação pós-lesão.',
    aceita_novos: true,
    nota_espera: 5.0,
    nota_atendimento: 5.0,
    consultorios: [
      ConsultorioModel(
        label: 'Consultório Meireles',
        endereco: 'R. Barbosa de Freitas, 900 · Meireles, Fortaleza',
      ),
    ],
    convenios: [
      ConvenioModel(id: 'i1', nome: 'Amil'),
      ConvenioModel(id: 'i2', nome: 'Hapvida'),
      ConvenioModel(id: 'i3', nome: 'Unimed'),
    ],
    percentual_convenio: 97,
    formacao: [
      'Medicina — Universidade de Fortaleza',
      'Residência em Medicina do Esporte — Universidade Federal de São Paulo',
    ],
    nomes_clinica: ['Clínica de Medicina Esportiva Meireles'],
    afiliacoes: ['Hospital Geral de Fortaleza'],
    certificacoes: [
      'Sociedade Brasileira de Medicina do Exercício e do Esporte',
    ],
    idiomas: ['Português', 'Espanhol'],
    total_fotos: 4,
    horarios: [
      GrupoHorarioModel(
        data: 'Qui, 8 fev',
        horarios: ['08:00', '09:30', '11:00', '15:00', '17:00'],
      ),
      GrupoHorarioModel(data: 'Sex, 9 fev', horarios: ['08:00', '10:00']),
      GrupoHorarioModel(
        data: 'Ter, 13 fev',
        horarios: ['08:00', '09:30', '11:00', '15:00', '17:00'],
      ),
    ],
    avaliacoes: [
      ReviewMedicoModel(
        autor: 'Bruna K.',
        data: '18/12/2025',
        nota: 5,
        comentario:
            'Atendimento por vídeo funcionou perfeitamente, muito prático.',
        verificada: true,
      ),
      ReviewMedicoModel(
        autor: 'Igor T.',
        data: '01/12/2025',
        nota: 5,
        comentario:
            'Excelente profissional, resolveu meu problema rapidamente.',
        verificada: true,
      ),
    ],
  ),
  'p3': MedicoModel(
    id: 'p3',
    bio:
        'Ortopedista com atuação em cirurgia de joelho e quadril, priorizando tratamentos minimamente invasivos.',
    aceita_novos: true,
    nota_espera: 4.8,
    nota_atendimento: 4.9,
    consultorios: [
      ConsultorioModel(
        label: 'Consultório Aldeota',
        endereco: 'Av. Dom Luís, 300 · Aldeota, Fortaleza',
      ),
    ],
    convenios: [
      ConvenioModel(id: 'i1', nome: 'Bradesco Saúde'),
      ConvenioModel(id: 'i2', nome: 'SulAmérica'),
      ConvenioModel(id: 'i3', nome: 'Unimed'),
      ConvenioModel(id: 'i4', nome: 'Cassi'),
    ],
    percentual_convenio: 98,
    formacao: [
      'Medicina — Universidade Federal do Ceará',
      'Residência em Ortopedia e Traumatologia — Hospital Geral de Fortaleza',
    ],
    nomes_clinica: ['Centro de Ortopedia Dom Luís'],
    afiliacoes: ['Hospital Monte Klinikum'],
    certificacoes: ['Sociedade Brasileira de Ortopedia e Traumatologia'],
    idiomas: ['Português'],
    total_fotos: 3,
    horarios: [
      GrupoHorarioModel(
        data: 'Qui, 8 fev',
        horarios: ['09:00', '10:00', '13:30'],
      ),
      GrupoHorarioModel(data: 'Sex, 9 fev', horarios: ['09:00', '11:00']),
      GrupoHorarioModel(
        data: 'Seg, 12 fev',
        horarios: ['09:00', '10:00', '13:30', '15:00'],
      ),
    ],
    avaliacoes: [
      ReviewMedicoModel(
        autor: 'Fernanda C.',
        data: '22/12/2025',
        nota: 5,
        comentario:
            'Muito atencioso e explicou todo o pós-operatório com clareza.',
        verificada: true,
      ),
      ReviewMedicoModel(
        autor: 'Lucas A.',
        data: '10/12/2025',
        nota: 5,
        comentario: 'Recomendo, atendimento rápido e eficiente.',
        verificada: true,
      ),
    ],
  ),
  'p4': MedicoModel(
    id: 'p4',
    bio:
        'Fisioterapeuta com foco em reabilitação ortopédica e recuperação funcional pós-cirúrgica.',
    aceita_novos: true,
    nota_espera: 4.7,
    nota_atendimento: 4.9,
    consultorios: [
      ConsultorioModel(
        label: 'Consultório Meireles',
        endereco: 'R. Monsenhor Bruno, 1200 · Meireles, Fortaleza',
      ),
    ],
    convenios: [
      ConvenioModel(id: 'i1', nome: 'Amil'),
      ConvenioModel(id: 'i2', nome: 'Hapvida'),
    ],
    percentual_convenio: 95,
    formacao: [
      'Fisioterapia — Universidade de Fortaleza',
      'Especialização em Fisioterapia Ortopédica e Esportiva',
    ],
    nomes_clinica: ['Studio de Reabilitação Monsenhor Bruno'],
    afiliacoes: [],
    certificacoes: ['Conselho Regional de Fisioterapia e Terapia Ocupacional'],
    idiomas: ['Português', 'Inglês'],
    total_fotos: 5,
    horarios: [
      GrupoHorarioModel(
        data: 'Sex, 9 fev',
        horarios: ['08:00', '09:00', '10:00', '16:00'],
      ),
      GrupoHorarioModel(data: 'Sáb, 10 fev', horarios: ['08:00', '09:00']),
    ],
    avaliacoes: [
      ReviewMedicoModel(
        autor: 'Marina V.',
        data: '15/12/2025',
        nota: 5,
        comentario:
            'Sessões muito bem conduzidas, evolução visível a cada semana.',
        verificada: true,
      ),
      ReviewMedicoModel(
        autor: 'Diego M.',
        data: '03/12/2025',
        nota: 4,
        comentario: 'Ótimo profissional, só a agenda é um pouco concorrida.',
        verificada: false,
      ),
    ],
  ),
  'p5': MedicoModel(
    id: 'p5',
    bio:
        'Ortopedista clínico-geral, com atendimento humanizado voltado a lesões do dia a dia e acompanhamento contínuo.',
    aceita_novos: true,
    nota_espera: 4.6,
    nota_atendimento: 4.8,
    consultorios: [
      ConsultorioModel(
        label: 'Consultório Edson Queiroz',
        endereco: 'Av. Washington Soares, 800 · Edson Queiroz, Fortaleza',
      ),
    ],
    convenios: [
      ConvenioModel(id: 'i1', nome: 'Unimed'),
      ConvenioModel(id: 'i2', nome: 'SulAmérica'),
    ],
    percentual_convenio: 96,
    formacao: [
      'Medicina — Unichristus',
      'Residência em Ortopedia e Traumatologia — Hospital Geral de Fortaleza',
    ],
    nomes_clinica: ['Clínica Washington Soares'],
    afiliacoes: ['Hospital Geral de Fortaleza'],
    certificacoes: ['Sociedade Brasileira de Ortopedia e Traumatologia'],
    idiomas: ['Português'],
    total_fotos: 2,
    horarios: [
      GrupoHorarioModel(data: 'Qui, 8 fev', horarios: ['10:00', '14:00']),
      GrupoHorarioModel(
        data: 'Sáb, 10 fev',
        horarios: ['09:00', '10:00', '11:00', '15:00', '16:00'],
      ),
      GrupoHorarioModel(data: 'Dom, 11 fev', horarios: ['09:00']),
    ],
    avaliacoes: [
      ReviewMedicoModel(
        autor: 'Letícia O.',
        data: '28/11/2025',
        nota: 5,
        comentario: 'Consulta tranquila e explicações bem claras.',
        verificada: true,
      ),
      ReviewMedicoModel(
        autor: 'Bruno A.',
        data: '14/11/2025',
        nota: 4,
        comentario: 'Bom médico, recomendo para dores no dia a dia.',
        verificada: true,
      ),
    ],
  ),
  '1': MedicoModel(
    id: '1',
    bio:
        'Clínico geral com atendimento humanizado, focado em prevenção e acompanhamento contínuo da saúde do paciente.',
    aceita_novos: true,
    nota_espera: 4.9,
    nota_atendimento: 5.0,
    consultorios: [
      ConsultorioModel(
        label: 'Consultório Aldeota',
        endereco: 'Av. Santos Dumont, 1200 · Aldeota, Fortaleza',
      ),
    ],
    convenios: [
      ConvenioModel(id: 'i1', nome: 'Amil'),
      ConvenioModel(id: 'i2', nome: 'Unimed'),
      ConvenioModel(id: 'i3', nome: 'Bradesco Saúde'),
    ],
    percentual_convenio: 98,
    formacao: [
      'Medicina — Universidade Federal do Ceará',
      'Residência em Clínica Médica — Hospital Geral de Fortaleza',
    ],
    nomes_clinica: ['Clínica Geral Aldeota'],
    afiliacoes: ['Hospital São Carlos'],
    certificacoes: ['Sociedade Brasileira de Clínica Médica'],
    idiomas: ['Português', 'Inglês'],
    total_fotos: 4,
    horarios: [
      GrupoHorarioModel(
        data: 'Qui, 8 fev',
        horarios: ['09:00', '10:00', '14:00'],
      ),
      GrupoHorarioModel(
        data: 'Sex, 9 fev',
        horarios: ['09:00', '11:00', '15:00'],
      ),
    ],
    avaliacoes: [
      ReviewMedicoModel(
        autor: 'Marina V.',
        data: '10/12/2025',
        nota: 5,
        comentario:
            'Atendimento excelente, muito atencioso e explicou tudo direitinho.',
        verificada: true,
      ),
      ReviewMedicoModel(
        autor: 'Pedro L.',
        data: '28/11/2025',
        nota: 5,
        comentario: 'Sempre consulto com ele, recomendo muito.',
        verificada: true,
      ),
    ],
  ),
  '2': MedicoModel(
    id: '2',
    bio:
        'Pediatra dedicada ao acompanhamento do crescimento e desenvolvimento infantil, do recém-nascido à adolescência.',
    aceita_novos: true,
    nota_espera: 4.8,
    nota_atendimento: 5.0,
    consultorios: [
      ConsultorioModel(
        label: 'Consultório Meireles',
        endereco: 'R. Barbosa de Freitas, 450 · Meireles, Fortaleza',
      ),
    ],
    convenios: [
      ConvenioModel(id: 'i1', nome: 'Hapvida'),
      ConvenioModel(id: 'i2', nome: 'Unimed'),
    ],
    percentual_convenio: 97,
    formacao: [
      'Medicina — Universidade de Fortaleza',
      'Residência em Pediatria — Hospital Infantil Albert Sabin',
    ],
    nomes_clinica: ['Clínica Pediátrica Meireles'],
    afiliacoes: ['Hospital Infantil Albert Sabin'],
    certificacoes: ['Sociedade Brasileira de Pediatria'],
    idiomas: ['Português'],
    total_fotos: 3,
    horarios: [
      GrupoHorarioModel(
        data: 'Qui, 8 fev',
        horarios: ['08:30', '09:30', '13:00'],
      ),
      GrupoHorarioModel(
        data: 'Seg, 12 fev',
        horarios: ['08:30', '09:30', '10:30'],
      ),
    ],
    avaliacoes: [
      ReviewMedicoModel(
        autor: 'Camila S.',
        data: '05/12/2025',
        nota: 5,
        comentario: 'Ótima com crianças, minha filha adorou a consulta.',
        verificada: true,
      ),
      ReviewMedicoModel(
        autor: 'Diego M.',
        data: '19/11/2025',
        nota: 5,
        comentario: 'Muito atenciosa e paciente com os pequenos.',
        verificada: true,
      ),
    ],
  ),
  '3': MedicoModel(
    id: '3',
    bio:
        'Ortopedista com experiência em traumatologia e tratamento de lesões articulares e musculares.',
    aceita_novos: true,
    nota_espera: 4.6,
    nota_atendimento: 4.7,
    consultorios: [
      ConsultorioModel(
        label: 'Consultório Centro',
        endereco: 'R. Major Facundo, 500 · Centro, Fortaleza',
      ),
    ],
    convenios: [
      ConvenioModel(id: 'i1', nome: 'SulAmérica'),
      ConvenioModel(id: 'i2', nome: 'Bradesco Saúde'),
    ],
    percentual_convenio: 95,
    formacao: [
      'Medicina — Unichristus',
      'Residência em Ortopedia e Traumatologia — Hospital Geral de Fortaleza',
    ],
    nomes_clinica: ['Clínica Ortopédica Centro'],
    afiliacoes: ['Hospital Geral de Fortaleza'],
    certificacoes: ['Sociedade Brasileira de Ortopedia e Traumatologia'],
    idiomas: ['Português'],
    total_fotos: 2,
    horarios: [
      GrupoHorarioModel(data: 'Sex, 9 fev', horarios: ['10:00', '11:00']),
      GrupoHorarioModel(
        data: 'Ter, 13 fev',
        horarios: ['10:00', '11:00', '16:00'],
      ),
    ],
    avaliacoes: [
      ReviewMedicoModel(
        autor: 'Fernanda C.',
        data: '02/12/2025',
        nota: 5,
        comentario: 'Resolveu meu problema no joelho rapidamente.',
        verificada: true,
      ),
      ReviewMedicoModel(
        autor: 'Bruno A.',
        data: '15/11/2025',
        nota: 4,
        comentario: 'Bom atendimento, um pouco de espera.',
        verificada: false,
      ),
    ],
  ),
  '4': MedicoModel(
    id: '4',
    bio:
        'Dermatologista com atuação em dermatologia clínica e estética, com foco em cuidados personalizados.',
    aceita_novos: false,
    nota_espera: 4.9,
    nota_atendimento: 4.9,
    consultorios: [
      ConsultorioModel(
        label: 'Consultório Aldeota',
        endereco: 'Av. Santos Dumont, 2200 · Aldeota, Fortaleza',
      ),
    ],
    convenios: [
      ConvenioModel(id: 'i1', nome: 'Amil'),
      ConvenioModel(id: 'i2', nome: 'SulAmérica'),
    ],
    percentual_convenio: 96,
    formacao: [
      'Medicina — Universidade Federal do Ceará',
      'Residência em Dermatologia — Hospital das Clínicas (USP)',
    ],
    nomes_clinica: ['Clínica Dermatológica Aldeota'],
    afiliacoes: [],
    certificacoes: ['Sociedade Brasileira de Dermatologia'],
    idiomas: ['Português', 'Inglês'],
    total_fotos: 5,
    horarios: [
      GrupoHorarioModel(data: 'Seg, 12 fev', horarios: ['14:00', '15:00']),
      GrupoHorarioModel(data: 'Qua, 14 fev', horarios: ['09:00', '10:00']),
    ],
    avaliacoes: [
      ReviewMedicoModel(
        autor: 'Letícia O.',
        data: '22/11/2025',
        nota: 5,
        comentario:
            'Tratamento excelente, pele muito melhor depois de algumas sessões.',
        verificada: true,
      ),
      ReviewMedicoModel(
        autor: 'Renato M.',
        data: '08/11/2025',
        nota: 5,
        comentario: 'Profissional muito cuidadosa e atenciosa.',
        verificada: true,
      ),
    ],
  ),
  '5': MedicoModel(
    id: '5',
    bio:
        'Ginecologista com abordagem acolhedora, dedicada à saúde da mulher em todas as fases da vida.',
    aceita_novos: true,
    nota_espera: 5.0,
    nota_atendimento: 5.0,
    consultorios: [
      ConsultorioModel(
        label: 'Consultório Cocó',
        endereco: 'Av. Rogaciano Leite, 800 · Cocó, Fortaleza',
      ),
    ],
    convenios: [
      ConvenioModel(id: 'i1', nome: 'Unimed'),
      ConvenioModel(id: 'i2', nome: 'Hapvida'),
      ConvenioModel(id: 'i3', nome: 'NotreDame Intermédica'),
    ],
    percentual_convenio: 99,
    formacao: [
      'Medicina — Universidade Federal do Ceará',
      'Residência em Ginecologia e Obstetrícia — Maternidade Escola Assis Chateaubriand',
    ],
    nomes_clinica: ['Clínica da Mulher Cocó'],
    afiliacoes: ['Maternidade Escola Assis Chateaubriand'],
    certificacoes: ['Federação Brasileira de Ginecologia e Obstetrícia'],
    idiomas: ['Português', 'Espanhol'],
    total_fotos: 4,
    horarios: [
      GrupoHorarioModel(
        data: 'Qui, 8 fev',
        horarios: ['09:00', '10:00', '11:00', '15:00'],
      ),
      GrupoHorarioModel(data: 'Sex, 9 fev', horarios: ['09:00', '14:00']),
    ],
    avaliacoes: [
      ReviewMedicoModel(
        autor: 'Ana B.',
        data: '18/12/2025',
        nota: 5,
        comentario: 'Consulta muito acolhedora, me senti super à vontade.',
        verificada: true,
      ),
      ReviewMedicoModel(
        autor: 'Camila S.',
        data: '30/11/2025',
        nota: 5,
        comentario: 'Excelente profissional, super recomendo.',
        verificada: true,
      ),
    ],
  ),
};
