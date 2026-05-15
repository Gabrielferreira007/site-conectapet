# 🐾 ConectaPet - Guia Completo de Instalação

## 📋 Sobre o Projeto

ConectaPet é uma plataforma web que conecta ONGs de proteção animal a voluntários.

**Características:**
- ✅ Design moderno em rosa/magenta com formas orgânicas
- ✅ 3 tipos de usuários: Voluntário, ONG e Administrador
- ✅ Navegação completa com React Router v7
- ✅ Dashboards específicos para cada perfil
- ✅ Sistema de mensagens, agenda e busca
- ✅ Gráficos e relatórios (Recharts)
- ✅ Totalmente responsivo

---

## 🚀 Instalação do Projeto

### 1. Pré-requisitos
```bash
# Instalar Node.js (v18 ou superior)
# Instalar pnpm
npm install -g pnpm
```

### 2. Criar novo projeto (se começar do zero)
```bash
# Criar projeto Vite + React + TypeScript
pnpm create vite@latest conectapet --template react-ts
cd conectapet
```

### 3. Instalar dependências

**Copie o conteúdo do `package.json` fornecido abaixo**, ou instale manualmente:

```bash
# Dependências principais
pnpm add react-router@7.13.0
pnpm add lucide-react@0.487.0
pnpm add recharts@2.15.2
pnpm add clsx@2.1.1
pnpm add tailwind-merge@3.2.0

# Tailwind CSS v4
pnpm add -D tailwindcss@4.1.12 @tailwindcss/vite@4.1.12

# Build tools
pnpm add -D vite@6.3.5 @vitejs/plugin-react@4.7.0
```

### 4. Copiar arquivos do projeto

Copie todos os arquivos da estrutura abaixo para o seu projeto.

---

## 📁 Estrutura de Arquivos

```
conectapet/
├── src/
│   ├── app/
│   │   ├── components/          # Componentes reutilizáveis
│   │   │   ├── Badge.tsx
│   │   │   ├── Button.tsx
│   │   │   ├── Card.tsx
│   │   │   ├── Input.tsx
│   │   │   ├── Navbar.tsx
│   │   │   └── OrganicBlob.tsx
│   │   ├── layouts/             # Layouts para rotas aninhadas
│   │   │   ├── AdminLayout.tsx
│   │   │   ├── ONGLayout.tsx
│   │   │   └── VolunteerLayout.tsx
│   │   ├── pages/               # Páginas da aplicação
│   │   │   ├── LandingPage.tsx
│   │   │   ├── Login.tsx
│   │   │   ├── Signup.tsx
│   │   │   ├── NotFound.tsx
│   │   │   ├── VolunteerDashboard.tsx
│   │   │   ├── VolunteerProfile.tsx
│   │   │   ├── VolunteerSearch.tsx
│   │   │   ├── VolunteerMessages.tsx
│   │   │   ├── VolunteerCalendar.tsx
│   │   │   ├── ONGDashboard.tsx
│   │   │   ├── ONGProfile.tsx
│   │   │   ├── ONGCreateNeed.tsx
│   │   │   ├── ONGSearchVolunteers.tsx
│   │   │   ├── ONGMessages.tsx
│   │   │   ├── AdminDashboard.tsx
│   │   │   ├── AdminUsers.tsx
│   │   │   ├── AdminValidation.tsx
│   │   │   └── AdminReports.tsx
│   │   ├── routes.tsx           # Configuração de rotas
│   │   └── App.tsx              # Componente raiz
│   └── styles/
│       ├── theme.css            # Tema rosa/magenta
│       ├── fonts.css            # Fontes (se necessário)
│       ├── globals.css          # Estilos globais
│       └── index.css            # Entry point CSS
├── package.json
├── vite.config.ts
└── tsconfig.json
```

---

## 📦 package.json

```json
{
  "name": "conectapet",
  "private": true,
  "version": "1.0.0",
  "type": "module",
  "scripts": {
    "dev": "vite",
    "build": "vite build",
    "preview": "vite preview"
  },
  "dependencies": {
    "react": "18.3.1",
    "react-dom": "18.3.1",
    "react-router": "7.13.0",
    "lucide-react": "0.487.0",
    "recharts": "2.15.2",
    "clsx": "2.1.1",
    "tailwind-merge": "3.2.0"
  },
  "devDependencies": {
    "@vitejs/plugin-react": "4.7.0",
    "@tailwindcss/vite": "4.1.12",
    "tailwindcss": "4.1.12",
    "vite": "6.3.5",
    "typescript": "^5.0.0",
    "@types/react": "^18.0.0",
    "@types/react-dom": "^18.0.0"
  }
}
```

---

## ⚙️ vite.config.ts

```typescript
import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'
import tailwindcss from '@tailwindcss/vite'

export default defineConfig({
  plugins: [react(), tailwindcss()],
})
```

---

## 🎨 src/styles/theme.css

```css
@custom-variant dark (&:is(.dark *));

:root {
  --font-size: 16px;
  --background: #ffffff;
  --foreground: #1f2937;
  --card: #ffffff;
  --card-foreground: #1f2937;
  --popover: #ffffff;
  --popover-foreground: #1f2937;
  --primary: #ec4899;
  --primary-foreground: #ffffff;
  --secondary: #fce7f3;
  --secondary-foreground: #831843;
  --muted: #f3f4f6;
  --muted-foreground: #6b7280;
  --accent: #fdf2f8;
  --accent-foreground: #831843;
  --destructive: #ef4444;
  --destructive-foreground: #ffffff;
  --border: rgba(0, 0, 0, 0.08);
  --input: transparent;
  --input-background: #f9fafb;
  --switch-background: #e5e7eb;
  --font-weight-medium: 500;
  --font-weight-normal: 400;
  --ring: #ec4899;
  --chart-1: #ec4899;
  --chart-2: #f472b6;
  --chart-3: #fbbf24;
  --chart-4: #60a5fa;
  --chart-5: #34d399;
  --radius: 1rem;
  --sidebar: #fdf2f8;
  --sidebar-foreground: #1f2937;
  --sidebar-primary: #ec4899;
  --sidebar-primary-foreground: #ffffff;
  --sidebar-accent: #fce7f3;
  --sidebar-accent-foreground: #831843;
  --sidebar-border: rgba(0, 0, 0, 0.08);
  --sidebar-ring: #ec4899;
}

@theme inline {
  --color-background: var(--background);
  --color-foreground: var(--foreground);
  --color-card: var(--card);
  --color-card-foreground: var(--card-foreground);
  --color-popover: var(--popover);
  --color-popover-foreground: var(--popover-foreground);
  --color-primary: var(--primary);
  --color-primary-foreground: var(--primary-foreground);
  --color-secondary: var(--secondary);
  --color-secondary-foreground: var(--secondary-foreground);
  --color-muted: var(--muted);
  --color-muted-foreground: var(--muted-foreground);
  --color-accent: var(--accent);
  --color-accent-foreground: var(--accent-foreground);
  --color-destructive: var(--destructive);
  --color-destructive-foreground: var(--destructive-foreground);
  --color-border: var(--border);
  --color-input: var(--input);
  --color-input-background: var(--input-background);
  --color-switch-background: var(--switch-background);
  --color-ring: var(--ring);
  --color-chart-1: var(--chart-1);
  --color-chart-2: var(--chart-2);
  --color-chart-3: var(--chart-3);
  --color-chart-4: var(--chart-4);
  --color-chart-5: var(--chart-5);
  --radius-sm: calc(var(--radius) - 4px);
  --radius-md: calc(var(--radius) - 2px);
  --radius-lg: var(--radius);
  --radius-xl: calc(var(--radius) + 4px);
}

@layer base {
  * {
    @apply border-border outline-ring/50;
  }

  body {
    @apply bg-background text-foreground;
  }

  html {
    font-size: var(--font-size);
  }

  h1 {
    font-size: var(--text-2xl);
    font-weight: var(--font-weight-medium);
    line-height: 1.5;
  }

  h2 {
    font-size: var(--text-xl);
    font-weight: var(--font-weight-medium);
    line-height: 1.5;
  }

  h3 {
    font-size: var(--text-lg);
    font-weight: var(--font-weight-medium);
    line-height: 1.5;
  }

  h4 {
    font-size: var(--text-base);
    font-weight: var(--font-weight-medium);
    line-height: 1.5;
  }
}
```

---

## 🏃 Como Executar

```bash
# Instalar dependências
pnpm install

# Rodar em desenvolvimento
pnpm dev

# Build para produção
pnpm build

# Preview da build
pnpm preview
```

O projeto estará disponível em: **http://localhost:5173**

---

## 🗺️ Rotas da Aplicação

| Rota | Descrição |
|------|-----------|
| `/` | Landing Page |
| `/login` | Tela de login |
| `/signup` | Tela de cadastro |
| `/volunteer` | Dashboard do voluntário |
| `/volunteer/profile` | Perfil do voluntário |
| `/volunteer/search` | Buscar oportunidades |
| `/volunteer/messages` | Mensagens |
| `/volunteer/calendar` | Agenda |
| `/ong` | Dashboard da ONG |
| `/ong/profile` | Perfil da ONG |
| `/ong/create-need` | Criar necessidade |
| `/ong/search-volunteers` | Buscar voluntários |
| `/ong/messages` | Mensagens |
| `/admin` | Dashboard administrativo |
| `/admin/users` | Gerenciar usuários |
| `/admin/validation` | Validar ONGs |
| `/admin/reports` | Relatórios |

---

## 📝 Notas Importantes

1. **React Router v7**: Usa a API `Component:` ao invés de `element:`
2. **Layouts**: Rotas aninhadas precisam de `<Outlet />` 
3. **Tailwind v4**: Nova sintaxe com `@theme inline`
4. **Cores**: Tema rosa/magenta (#ec4899) como primária

---

## 📧 Contato

Projeto desenvolvido para conectar ONGs e voluntários na proteção animal 🐾

---

**Boa sorte com o desenvolvimento!** 🚀
