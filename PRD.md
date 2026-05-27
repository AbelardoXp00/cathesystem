# PRD - CatheSystem

Este Documento de Requisitos do Produto (PRD) serve como a especificação central do **CatheSystem**, detalhando as funcionalidades implementadas, regras de negócio estabelecidas e o planejamento de futuras expansões.

---

## 1. Visão Geral do Produto

O **CatheSystem** é um sistema web de gestão para a catequese de uma paróquia católica. Nesta fase inicial, o sistema atende exclusivamente à **Coordenação de Catequese** para centralizar cadastros, acompanhar o andamento de turmas, acompanhar sacramentos recebidos por catequizandos e gerenciar o calendário de eventos paroquiais.

---

## 2. Escopo Técnico e Stack

O projeto segue as seguintes especificações tecnológicas:
- **Framework**: Ruby on Rails 8.1.x
- **Banco de Dados**: PostgreSQL
- **Frontend**: Tailwind CSS (v4) + Hotwire (Turbo/Stimulus)
- **Autenticação**: Devise (Restrito à Coordenação nesta fase)
- **Upload de Arquivos**: Active Storage (para fotos de perfil e documentos pessoais/sacramentados)
- **Exclusão Lógica**: Gem `discard` (garante histórico de dados via `discarded_at`)

---

## 3. Diretrizes de Design e Interface (UI/UX)

- **Fundo / Cores Primárias**: Azul escuro profundo e slate (`bg-slate-900` / `bg-slate-950`).
- **Cards e Textos**: Fundo de cards em `slate-900` e textos claros/brancos para alto contraste.
- **Destaques / Ações**: Amarelo dourado (`text-yellow-500` / `bg-yellow-500`).
- **Tipografia**: Fonte Google Fonts **Outfit** para títulos e **Inter** para textos gerais.
- **Transições e Modais**: Animações suaves de hover, micro-interações, desfoque de fundo (`backdrop-blur-sm`) e modais integrados.

---

## 4. Regras de Negócio e Validações

### 4.1. Restrição de Idades para Sacramentos
- **Primeira Eucaristia**: O catequizando deve possuir 12 anos completos até a data de realização do sacramento (geralmente realizada no final do ano corrente).
- **Crisma**: O catequizando deve possuir 15 anos completos até a data de realização do sacramento (geralmente realizada no final do ano corrente).

### 4.2. Padrões de Formatação de Dados (Máscaras de Entrada)
Todos os campos numéricos e identificadores devem seguir e validar padrões de formatação estritos para evitar inconsistências no banco de dados:
- **CPF (Catequizandos e Responsáveis)**: Obrigatório conter 11 dígitos, formatado no padrão `000.000.000-00`.
- **Telefone (Catequistas e Responsáveis)**: Formatado no padrão `(00) 00000-0000`.
- **RG / Identidade (Catequizandos)**: Validado no padrão numérico de caracteres com pontos e traços.

---

## 5. Modelagem de Dados (Banco de Dados)

```mermaid
erDiagram
    User ||--o{ Evento : "cria/gerencia"
    Catequista ||--o{ Turma : "lidera"
    Turma ||--o{ Matricula : "possui"
    Catequizando ||--o{ Matricula : "vinculado"
    Catequizando }o--o{ Responsavel : "vinculado"
```

### Entidades Detalhadas:
1. **User (Devise)**: Coordenador/Administrador.
   - `email` (string, único)
   - `nome` (string)
   - `encrypted_password` (string)
2. **Catequista**:
   - `nome_completo` (string)
   - `telefone` (string)
   - `email` (string, único)
   - `ativo` (boolean, padrão true)
   - `discarded_at` (datetime)
3. **Catequizando**:
   - `nome_completo` (string)
   - `data_nascimento` (date)
   - `identidade` (string)
   - `cpf` (string)
   - `condicoes_especiais` (text)
   - `batismo` (boolean, padrão false)
   - `eucaristia` (boolean, padrão false)
   - `crisma` (boolean, padrão false)
   - `discarded_at` (datetime)
   - *Anexos*: `foto_perfil` (1 arquivo), `documentos_pessoais` (múltiplos), `certificados_sacramentos` (múltiplos).
4. **Responsavel**:
   - `nome_completo` (string)
   - `telefone` (string)
   - `parentesco` (string)
   - `cpf` (string)
   - `discarded_at` (datetime)
5. **Turma**:
   - `nome` (string)
   - `ano_letivo` (integer)
   - `horario` (string)
   - `sala` (string)
   - `catequista_id` (integer, opcional)
   - `discarded_at` (datetime)
6. **Matricula** (Tabela Pivot):
   - `catequizando_id` (integer)
   - `turma_id` (integer)
   - `status` (enum: `ativo`, `concluido`, `desistente`)
7. **Evento**:
   - `titulo` (string)
   - `descricao` (text)
   - `data_inicio` (datetime)
   - `data_fim` (datetime)
   - `local` (string)
   - `discarded_at` (datetime)

---

## 6. Funcionalidades Atuais (Fase 1)

- [x] **Autenticação**: Controle de login e logout seguro para a coordenação via Devise.
- [x] **Painel Geral (Dashboard)**: Métricas rápidas de alunos, turmas, alertas de atenção à saúde (autismo, TDAH, PCD) e cronograma dos próximos eventos.
- [x] **Gestão de Catequistas**: Cadastro, edição, visualização das turmas lideradas e arquivamento via soft delete.
- [x] **Gestão de Turmas**: Alocação de horários, associação com catequistas e controle de matrículas de alunos.
- [x] **Gestão de Catequizandos**: Ficha cadastral integrada, histórico de sacramentos, upload de fotos e documentos pessoais, e listagem rápida com crachás visuais de sacramentação.
- [x] **Vínculo Multirresponsável**: Cadastro direto de múltiplos responsáveis (ex: Pai e Mãe) na mesma ficha do catequizando.
- [x] **Área de Documentos**: Tela para coordenação visualizar online e baixar arquivos de RG, certidões de batismo e crisma dos catequizandos.
- [x] **Calendário com Modal Interativo**: Criação de novos eventos diretamente na listagem através de um modal com mini-calendário dinâmico.

---

## 7. Roadmap de Expansões (Próximas Fases)

### Fase 2: Módulo de Comunicação
- **Notificação de Eventos por E-mail**: Implementação de disparo automatizado de e-mails para os catequistas ativos sobre eventos e formações paroquiais próximos de acontecer.
- **Relatório de Validação de Idades**: Painel sinalizando alunos matriculados que atingirão a idade mínima (12 e 15 anos) para os sacramentos no ano vigente.

### Fase 3: Controle e Entrada Segura
- **Implementação de Máscaras no Frontend**: Aplicação de máscaras dinâmicas com JavaScript/Stimulus nos formulários para garantir a formatação de CPF (`000.000.000-00`) e telefone (`(00) 00000-0000`) em tempo de digitação.
- **Validação de Model no Rails**: Inclusão de regex de validação nos models do ActiveRecord correspondentes para validar dígitos verificadores e comprimentos dos campos de cadastro.
