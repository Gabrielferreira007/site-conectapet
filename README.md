# 🐾 ConectaPet

<div align="center">
  <img src="https://img.shields.io/badge/React-18.3.1-61dafb?style=for-the-badge&logo=react" />
  <img src="https://img.shields.io/badge/TypeScript-5.0-3178c6?style=for-the-badge&logo=typescript" />
  <img src="https://img.shields.io/badge/Tailwind-4.1.12-38bdf8?style=for-the-badge&logo=tailwindcss" />
  <img src="https://img.shields.io/badge/Vite-6.3.5-646cff?style=for-the-badge&logo=vite" />
</div>

<br />

> **Plataforma web que conecta ONGs de proteção animal a voluntários dedicados.**

---

## ✨ Características

- 🎨 **Design Moderno**: Interface rosa/magenta com formas orgânicas
- 👥 **Múltiplos Perfis**: Voluntário, ONG e Administrador
- 📱 **Totalmente Responsivo**: Funciona em desktop e mobile
- 🗺️ **Navegação Completa**: React Router v7 com rotas aninhadas
- 📊 **Dashboards**: Painéis específicos para cada tipo de usuário
- 💬 **Sistema de Mensagens**: Comunicação direta entre ONGs e voluntários
- 📅 **Agenda**: Gerenciamento de atividades voluntárias
- 🔍 **Busca Inteligente**: Filtros por localização, tipo e urgência
- 📈 **Relatórios**: Gráficos e estatísticas para administradores

---

## 🚀 Instalação Rápida

```bash
# 1. Instalar pnpm (se não tiver)
npm install -g pnpm

# 2. Clonar/extrair o projeto
cd conectapet

# 3. Instalar dependências
pnpm install

# 4. Rodar em desenvolvimento
pnpm dev

# 5. Acessar
# http://localhost:5173
```

---

## 📦 Dependências Principais

| Pacote | Versão | Uso |
|--------|--------|-----|
| `react` | 18.3.1 | Framework UI |
| `react-router` | 7.13.0 | Roteamento |
| `tailwindcss` | 4.1.12 | Estilização |
| `lucide-react` | 0.487.0 | Ícones |
| `recharts` | 2.15.2 | Gráficos |
| `vite` | 6.3.5 | Build tool |

---

## 🗂️ Estrutura do Projeto

```
src/
├── app/
│   ├── components/      # Componentes reutilizáveis
│   ├── layouts/         # Layouts com <Outlet />
│   ├── pages/           # 18 páginas da aplicação
│   ├── routes.tsx       # Configuração de rotas
│   └── App.tsx          # Componente raiz
└── styles/
    └── theme.css        # Tema rosa/magenta
```

---

## 🗺️ Rotas

### 🌐 Públicas
- `/` - Landing Page
- `/login` - Login
- `/signup` - Cadastro

### 👤 Voluntário
- `/volunteer` - Dashboard
- `/volunteer/search` - Buscar oportunidades
- `/volunteer/calendar` - Agenda
- `/volunteer/messages` - Mensagens
- `/volunteer/profile` - Perfil

### 🏢 ONG
- `/ong` - Dashboard
- `/ong/create-need` - Criar vaga
- `/ong/search-volunteers` - Buscar voluntários
- `/ong/messages` - Mensagens
- `/ong/profile` - Perfil

### 👨‍💼 Admin
- `/admin` - Dashboard
- `/admin/users` - Gerenciar usuários
- `/admin/validation` - Validar ONGs
- `/admin/reports` - Relatórios

---

## 🎨 Paleta de Cores

| Cor | Hex | Uso |
|-----|-----|-----|
| Primary | `#ec4899` | Rosa/Magenta principal |
| Secondary | `#fce7f3` | Rosa claro |
| Accent | `#fdf2f8` | Rosa muito claro |
| Background | `#ffffff` | Fundo branco |
| Foreground | `#1f2937` | Texto principal |

---

## 🧩 Componentes

### Reutilizáveis
- `Button` - Botões com variantes (primary, secondary, outline, ghost)
- `Card` - Cards com sombra e hover
- `Badge` - Tags coloridas por urgência
- `Input` - Inputs estilizados
- `Navbar` - Barra de navegação com logout
- `OrganicBlob` - Formas orgânicas decorativas

---

## 📝 Scripts

```bash
pnpm dev       # Desenvolvimento (localhost:5173)
pnpm build     # Build para produção
pnpm preview   # Preview da build
```

---

## 🛠️ Tecnologias

- **React 18** - Framework UI
- **TypeScript** - Tipagem estática
- **Vite** - Build tool ultra-rápido
- **Tailwind CSS v4** - Estilização utilitária
- **React Router v7** - Roteamento
- **Recharts** - Biblioteca de gráficos
- **Lucide React** - Ícones modernos

---

## 📄 Documentação

Consulte o arquivo `PROJETO_CONECTAPET.md` para documentação completa.

---

## 🐾 Sobre

ConectaPet foi desenvolvido para facilitar a conexão entre ONGs de proteção animal e voluntários dedicados, criando uma comunidade engajada em fazer a diferença na vida de animais resgatados.

---

<div align="center">
  <strong>Desenvolvido com 💖 para ajudar os animais</strong>
</div>
