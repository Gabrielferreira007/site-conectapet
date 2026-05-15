# 🐾 ConectaPet - Guia Completo de Instalação

## 📋 Pré-requisitos

Antes de começar, certifique-se de ter instalado:

- **Node.js** versão 18 ou superior → [Download](https://nodejs.org/)
- **pnpm** (gerenciador de pacotes) → Instalação abaixo

## 🚀 Passo 1: Instalar pnpm

```bash
npm install -g pnpm
```

## 📦 Passo 2: Extrair o Projeto

Extraia o arquivo `conectapet.zip` em uma pasta de sua preferência.

```bash
# Exemplo no Windows
C:\Projects\conectapet

# Exemplo no Mac/Linux
~/Projects/conectapet
```

## 🔧 Passo 3: Instalar Dependências

Abra o terminal na pasta do projeto e execute:

```bash
cd conectapet
pnpm install
```

Isso irá instalar todas as dependências necessárias (~100MB).

## ▶️ Passo 4: Rodar o Projeto

```bash
pnpm dev
```

O projeto será iniciado em: **http://localhost:5173**

## 🌐 Passo 5: Acessar no Navegador

Abra seu navegador e acesse:

```
http://localhost:5173
```

Você verá a Landing Page do ConectaPet!

---

## 📱 Como Testar as Funcionalidades

### 1️⃣ **Login e Navegação**

- Clique em **"Entrar"** na landing page
- Escolha o tipo de usuário (Voluntário, ONG ou Admin)
- Preencha qualquer e-mail e senha
- Clique em **"Entrar"**

### 2️⃣ **Dashboard do Voluntário**

Acesse: `/volunteer`

- ✅ Veja oportunidades de voluntariado
- ✅ Clique em **"Quero Ajudar"** para ver detalhes
- ✅ Confirme e a atividade vai para sua **Agenda**
- ✅ Estatísticas atualizam automaticamente

### 3️⃣ **Agenda**

Acesse: `/volunteer/calendar`

- ✅ Veja todas as atividades que você se cadastrou
- ✅ Clique no **X** para remover uma atividade
- ✅ Estatísticas dinâmicas (horas, ONGs apoiadas)

### 4️⃣ **Mensagens (NOVO! 💬)**

Acesse: `/volunteer/messages`

- ✅ Veja lista de conversas com ONGs
- ✅ Clique em uma conversa para abrir
- ✅ Digite uma mensagem e envie
- ✅ Receba resposta automática em 1.5s
- ✅ Histórico salvo no navegador

**Teste com outros perfis:**
- `/ong/messages` → Mensagens da ONG
- `/admin` → Dashboard do Admin

### 5️⃣ **Buscar Oportunidades**

Acesse: `/volunteer/search`

- ✅ 6 oportunidades diferentes
- ✅ Filtros funcionais
- ✅ Mesmo sistema de voluntariado

### 6️⃣ **Painel da ONG**

Acesse: `/ong`

- ✅ Criar necessidades
- ✅ Ver candidatos
- ✅ Buscar voluntários
- ✅ Trocar mensagens

### 7️⃣ **Painel Administrativo**

Acesse: `/admin`

- ✅ Dashboard com gráficos
- ✅ Gerenciar usuários
- ✅ Validar ONGs
- ✅ Relatórios

---

## 🎨 Recursos Implementados

### ✅ Autenticação
- Login multi-perfil (Voluntário, ONG, Admin)
- Cadastro com seleção de tipo
- Logout funcional

### ✅ Sistema de Voluntariado
- Modal de detalhes da oportunidade
- Confirmação de voluntariado
- Adição automática à agenda
- Persistência no localStorage

### ✅ Sistema de Mensagens (100% Funcional!)
- **Troca de mensagens em tempo real**
- **Múltiplas conversas por perfil**
- **Resposta automática simulada**
- **Histórico de mensagens**
- **Indicador de horário**
- **Persistência local**
- **Auto-scroll para última mensagem**

### ✅ Agenda
- Lista de atividades confirmadas
- Remover atividades
- Estatísticas dinâmicas

### ✅ Design
- Tema rosa/magenta
- Formas orgânicas (blobs)
- Ícones de pegadas
- Totalmente responsivo

---

## 🛠️ Comandos Úteis

```bash
# Rodar em desenvolvimento
pnpm dev

# Build para produção
pnpm build

# Preview da build
pnpm preview

# Limpar node_modules e reinstalar
rm -rf node_modules pnpm-lock.yaml
pnpm install
```

---

## 📂 Estrutura de Arquivos

```
conectapet/
├── src/
│   ├── app/
│   │   ├── components/      # Componentes reutilizáveis
│   │   │   ├── Button.tsx
│   │   │   ├── Card.tsx
│   │   │   ├── Badge.tsx
│   │   │   ├── Input.tsx
│   │   │   ├── Navbar.tsx
│   │   │   ├── NeedDetailsModal.tsx
│   │   │   ├── OrganicBlob.tsx
│   │   │   └── Toaster.tsx
│   │   ├── contexts/        # Gerenciamento de estado
│   │   │   ├── VolunteerContext.tsx
│   │   │   └── MessagesContext.tsx
│   │   ├── layouts/         # Layouts
│   │   │   ├── VolunteerLayout.tsx
│   │   │   ├── ONGLayout.tsx
│   │   │   └── AdminLayout.tsx
│   │   ├── pages/           # Todas as páginas
│   │   │   ├── LandingPage.tsx
│   │   │   ├── Login.tsx
│   │   │   ├── Signup.tsx
│   │   │   ├── VolunteerDashboard.tsx
│   │   │   ├── VolunteerMessages.tsx
│   │   │   ├── VolunteerCalendar.tsx
│   │   │   └── ... (18 páginas)
│   │   ├── routes.tsx       # Rotas
│   │   └── App.tsx          # Componente raiz
│   └── styles/
│       ├── theme.css        # Tema rosa/magenta
│       └── ...
├── package.json
└── vite.config.ts
```

---

## 🐛 Troubleshooting

### Erro: "command not found: pnpm"

```bash
npm install -g pnpm
```

### Erro: "Port 5173 is already in use"

```bash
# Matar processo na porta 5173
# Windows:
netstat -ano | findstr :5173
taskkill /PID <PID> /F

# Mac/Linux:
lsof -ti:5173 | xargs kill -9
```

### Mensagens não aparecem

- Verifique se está na rota correta: `/volunteer/messages` ou `/ong/messages`
- Limpe o localStorage: `localStorage.clear()` no console do navegador
- Recarregue a página

### Atividades não aparecem na agenda

- Clique em "Quero Ajudar" no Dashboard
- Confirme no modal
- Vá para `/volunteer/calendar`

---

## 🎯 Próximos Passos

Após testar o projeto, você pode:

1. **Modificar as cores** → `src/styles/theme.css`
2. **Adicionar mais funcionalidades** → Criar novos componentes
3. **Conectar backend real** → Substituir localStorage por API
4. **Deploy** → Hospedar em Vercel, Netlify, etc.

---

## 📞 Suporte

Se encontrar algum problema:

1. Verifique se todas as dependências foram instaladas
2. Limpe o cache: `pnpm store prune`
3. Reinstale: `rm -rf node_modules && pnpm install`

---

## 🎉 Pronto!

Seu projeto ConectaPet está rodando! 🐾

Explore todas as funcionalidades:
- ✅ Login/Logout
- ✅ Voluntariado com modal
- ✅ Mensagens funcionais
- ✅ Agenda dinâmica
- ✅ 3 tipos de usuários

**Divirta-se desenvolvendo!** 💖
