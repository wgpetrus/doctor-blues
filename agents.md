# AGENTS

## Objetivo

Este arquivo é o ponto de entrada das instruções do projeto.

As regras detalhadas estão centralizadas na pasta `llms/`.

---

## Fontes de instrução

Localizadas em:

```text
llms/
```

Arquivos oficiais:

- arquitetura-llms.txt
- design-llms.txt
- coments-llms.txt
- debugs-llms.txt
- widgets4llms.txt
- bindings-llms.txt
- navegacao-llms.txt
- onboarding-llms.txt
- packages-llms.txt

---

## Ordem de precedência

Aplicar sempre nesta ordem:

1. Solicitação explícita do desenvolvedor
2. Arquivos da pasta `llms/`
3. Este `agents.md`

Em caso de conflito, a regra de maior precedência vence.

---

## Regras globais

- Nunca executar build apenas para validar código ou arquitetura.
- Utilizar análise estática e lint dos arquivos alterados.
- Não utilizar TDD.
- Nunca criar testes sem solicitação explícita.
- Sempre reutilizar helpers e padrões já definidos pelo projeto.
- Sempre seguir os documentos da pasta `llms/`.

---

## Comunicação obrigatória

Antes de alterar qualquer arquivo, informar:

- O que será feito
- Como será feito
- Quais arquivos serão alterados

Após finalizar, informar:

- O que foi feito
- Como foi feito
- Complicações ou riscos encontrados
- Arquivos alterados intencionalmente
- Outros arquivos modificados no workspace

---

## Controle de escopo

Se houver:

- aumento relevante de escopo;
- alteração arquitetural;
- impacto em múltiplas features;
- conflito entre instruções;
- incerteza elevada;

parar e solicitar orientação antes de continuar.

---

## Atualização de documentação

Sempre que uma alteração impactar arquitetura, widgets, fluxos ou responsabilidades, avaliar a necessidade de atualizar os arquivos da pasta:

```text
llms/
```

A documentação faz parte da entrega.

---

## Git

Nunca executar ações de Git automaticamente.

Apenas lembrar o desenvolvedor de atualizar o repositório quando necessário.