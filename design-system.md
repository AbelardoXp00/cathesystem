# Design System - CatheSystem

Este documento descreve a identidade visual, padrões de UI, componentes e animações aplicadas no **CatheSystem**. O objetivo deste guia é garantir a consistência estética em todas as telas atuais e futuras do projeto.

---

## 1. Princípios do Design

1. **Aparência Premium**: Foco em layouts sofisticados inspirados em ferramentas modernas de SaaS, utilizando desfoques de fundo, gradientes sutis e bordas finas.
2. **Identidade Eclesiástica Sutil**: Presença de cores que remetem à solenidade (azul escuro e slate) combinadas com a luz e destaque litúrgico (amarelo dourado).
3. **Alto Contraste e Acessibilidade**: Texto puramente legível sobre fundos profundos para evitar fadiga ocular dos coordenadores durante períodos prolongados de uso.

---

## 2. Paleta de Cores (Tokens de Cores)

Utilizamos a paleta padrão do **Tailwind CSS (v4)** adaptada com os seguintes pesos e valores semânticos:

| Nome do Token | Classe Tailwind | Cor HEX (Aprox.) | Uso Principal |
| :--- | :--- | :--- | :--- |
| **Deep Background** | `bg-slate-950` | `#020617` | Fundo principal da aplicação. |
| **Card / Sidebar** | `bg-slate-900` | `#0f172a` | Fundo de painéis laterais, cards de listagem e tabelas. |
| **Border / Divider** | `border-slate-800` | `#1e293b` | Divisores de seção e bordas de inputs/cards. |
| **Light Border** | `border-slate-850` | `#1e293b90` | Bordas internas mais sutis. |
| **Text Primary** | `text-white` | `#ffffff` | Títulos e textos de alta prioridade. |
| **Text Secondary** | `text-slate-400` | `#94a3b8` | Subtítulos, descrições e labels secundárias. |
| **Accent / Highlight**| `text-yellow-500` / `bg-yellow-500` | `#eab308` | Botões de ação primária, datas ativas e badges litúrgicos. |
| **Accent Hover** | `bg-yellow-400` | `#facc15` | Estados de hover em botões primários. |
| **Success / Status** | `text-emerald-500` / `bg-emerald-500` | `#10b981` | Marcador de sacramentos recebidos ou status ativos. |
| **Danger / Alert** | `text-rose-500` / `bg-rose-500` | `#f43f5e` | Botões de cancelamento, arquivamento ou erros. |

---

## 3. Tipografia

Integramos duas fontes modernas do **Google Fonts** via folha de estilos geral:

- **Outfit**: Utilizada para títulos e seções que exigem destaque.
  - Configuração: `font-family: 'Outfit', sans-serif;`
  - Pesos recomendados: `font-bold` (700).
- **Inter**: Utilizada para textos corridos, tabelas, formulários e descrições.
  - Configuração: `font-family: 'Inter', sans-serif;`
  - Pesos recomendados: `font-normal` (400), `font-medium` (500), `font-semibold` (600).

---

## 4. Componentes e Controles de Interface

### 4.1. Botões

- **Ação Primária (Dourado)**:
  - Classes: `px-4 py-2 bg-yellow-500 hover:bg-yellow-400 text-slate-950 font-bold rounded-lg transition`
- **Ação Secundária / Voltar**:
  - Classes: `px-4 py-2 border border-slate-800 hover:bg-slate-900 text-slate-300 font-bold rounded-lg transition`
- **Ação de Perigo (Arquivar/Deletar)**:
  - Classes: `text-rose-500 hover:text-rose-400 font-bold transition`

### 4.2. Campos de Formulário (Inputs)

Todos os inputs do formulário compartilham da mesma estrutura de design escuro integrado:
- **Classes**: `appearance-none block w-full px-3 py-2 border border-slate-800 rounded-lg bg-slate-950 text-white placeholder-slate-500 focus:outline-none focus:ring-1 focus:ring-yellow-500 focus:border-yellow-500 text-sm`

### 4.3. Badges e Indicadores de Sacramentos

Indicam quais etapas de sacramentação o catequizando já completou (Batismo, Eucaristia, Crisma):
- **Não Concluído**: `w-6 h-6 rounded-full flex items-center justify-center font-bold text-xs bg-slate-950 text-slate-600 border border-slate-800` (Exibe "B", "E", "C").
- **Concluído**: `w-6 h-6 rounded-full flex items-center justify-center font-bold text-xs bg-emerald-500/10 text-emerald-500 border border-emerald-500/20` (Exibe "B", "E", "C").

---

## 5. Animações e Micro-interações

### 5.1. Transições Suaves
Todos os elementos interativos (botões, links, cards selecionáveis) usam transição curta para suavizar o feedback visual:
- **Classe**: `transition duration-200 ease-in-out` ou `duration-350` para transições de opacidade mais lentas.

### 5.2. Efeito de Foco e Vidro (Glassmorphism)
- **Modais**: Aplicação de desfoque de fundo com opacidade para destacar o conteúdo à frente:
  - **Fundo**: `bg-slate-900/80 backdrop-blur-sm`
  - **Sombra**: `shadow-2xl`
- **Menu Lateral (Sidebar)**: Link selecionado recebe um background em tom amarelo dourado sólido com texto contrastante escuro (`bg-yellow-500 text-slate-950`).

### 5.3. Efeito Pulsante (Pulse)
- Indicadores de atividade (como "Próximos Eventos" ou turmas com aulas agendadas hoje) utilizam a animação pulsante para guiar a atenção da coordenação:
  - **Classe**: `w-2.5 h-2.5 bg-emerald-500 rounded-full animate-pulse`
