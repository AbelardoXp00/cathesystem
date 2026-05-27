# CatheSystem ✠

O **CatheSystem** é um sistema web moderno e responsivo para gestão, organização e acompanhamento da catequese paroquial. Ele foi desenhado para facilitar a rotina dos coordenadores de catequese, permitindo centralizar informações de turmas, catequistas, catequizandos e eventos paroquiais com foco em acessibilidade e facilidade de uso.

## 🚀 Tecnologias Utilizadas

O projeto foi construído utilizando práticas modernas de desenvolvimento web com a seguinte stack:

*   **Framework**: [Ruby on Rails 8](https://rubyonrails.org/) (com hotwire/turbo para interações dinâmicas e fluidas).
*   **Banco de Dados**: [PostgreSQL](https://www.postgresql.org/).
*   **Estilização**: [Tailwind CSS](https://tailwindcss.com/) com design customizado em *Dark Mode* premium e tipografia moderna (Outfit).
*   **Autenticação**: [Devise](https://github.com/heartcombo/devise).
*   **Armazenamento de Arquivos**: Active Storage (para fotos de perfil, certidões de sacramentos e documentos pessoais).
*   **Exclusão Lógica (Lixeira)**: Gem `discard` para garantir que exclusões acidentais possam ser desfeitas.

---

## 🔑 Funcionalidades Principais

*   **📊 Painel Geral (Dashboard)**: Métricas consolidadas em tempo real sobre matrículas ativas, turmas ativas e alertas importantes de saúde ou condições especiais (TEA, TDAH, etc.).
*   **🎒 Gestão de Catequizandos**: Fichas detalhadas de cadastro de crianças e jovens, incluindo informações sobre responsáveis (vínculos dinâmicos), sacramentos já recebidos (Batismo, Eucaristia, Crisma) e uploads de documentos pessoais.
*   **🕊️ Gestão de Catequistas**: Cadastro e controle de voluntários, formas de contato e turmas sob sua responsabilidade.
*   **🏫 Organização de Turmas**: Alocação física de salas de aula, horários de encontros, controle de matrículas e designação rápida de catequistas.
*   **📅 Calendário de Eventos**: Planejamento de datas e eventos paroquiais através de um modal interativo e integrado, com bloqueio automático contra edição de eventos que já ocorreram.
*   **♻️ Lixeira do Sistema**: Área centralizada que permite à coordenação verificar tudo que foi arquivado ou inativado e restaurar os registros com segurança em um clique.
*   **🛡️ Painel do Administrador**: Área técnica exclusiva com telemetria do servidor em tempo real, feeds dinâmicos de auditoria recente e ações rápidas (como limpeza de cache e limpeza definitiva da lixeira).

---

## 🛠️ Como Executar o Projeto Localmente

### Pré-requisitos
Certifique-se de ter instalado:
*   Ruby (versão 3.3.0 ou superior)
*   PostgreSQL
*   NodeJS & Yarn/NPM

### Passos de Instalação

1. Clone o repositório:
   ```bash
   git clone https://github.com/seu-usuario/cathesystem.git
   cd cathesystem
   ```

2. Instale as dependências:
   ```bash
   bundle install
   npm install
   ```

3. Configure o banco de dados e as credenciais:
   ```bash
   rails db:prepare
   rails db:seed
   ```

4. Inicie o servidor de desenvolvimento:
   ```bash
   bin/dev
   ```

5. Acesse em seu navegador: `http://localhost:3000`
