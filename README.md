# Sistema Escolar Infantil 🏫

Sistema completo para gestão escolar infantil desenvolvido com Rails 8 (API) e Next.js 14 (Frontend).

## 🚀 Tecnologias

### Backend
- **Ruby on Rails 8** - API mode
- **PostgreSQL** - Banco de dados
- **Redis** - Cache e jobs
- **Sidekiq** - Background jobs
- **JWT** - Autenticação
- **Pundit** - Autorização
- **Prawn** - Geração de PDFs

### Frontend
- **Next.js 14** - Framework React
- **TypeScript** - Tipagem estática
- **Tailwind CSS** - Estilização
- **React Query** - Gerenciamento de estado
- **React Hook Form** - Formulários
- **Recharts** - Gráficos

## 📋 Funcionalidades

### Gestão de Pessoas
- ✅ Cadastro de alunos com dados pessoais
- ✅ Gestão de professores e salários
- ✅ Cadastro de responsáveis/pais
- ✅ Associação aluno-responsável

### Gestão Acadêmica
- ✅ Criação de turmas e matérias
- ✅ Controle de frequência
- ✅ Lançamento de notas
- ✅ Registro de ocorrências
- ✅ Períodos letivos (bimestres/trimestres)

### Gestão Financeira
- ✅ Controle de mensalidades
- ✅ Gestão de salários
- ✅ Contas a pagar/receber
- ✅ Dashboard financeiro
- ✅ Relatórios financeiros

### Relatórios
- ✅ Boletins de alunos (PDF)
- ✅ Relatórios de frequência
- ✅ Relatórios financeiros
- ✅ Exportação para Excel/PDF

### Sistema
- ✅ Autenticação JWT
- ✅ Diferentes níveis de acesso
- ✅ Interface responsiva
- ✅ API REST completa

## 🛠️ Instalação

### Pré-requisitos
- Docker e Docker Compose
- Ou: Ruby 3.3+, Node.js 18+, PostgreSQL, Redis

### Com Docker (Recomendado)

1. **Clone o repositório**
```bash
git clone <repository-url>
cd school-system
```

2. **Configure as variáveis de ambiente**
```bash
# Crie um arquivo .env na raiz do projeto
echo "RAILS_MASTER_KEY=$(openssl rand -hex 32)" > .env
```

3. **Execute com Docker Compose**
```bash
docker-compose up -d
```

4. **Configure o banco de dados**
```bash
docker-compose exec api rails db:create db:migrate db:seed
```

5. **Acesse o sistema**
- Frontend: http://localhost:3000
- API: http://localhost:3001

### Instalação Manual

#### Backend (Rails API)
```bash
cd school-api
bundle install
rails db:create db:migrate db:seed
rails server -p 3001
```

#### Frontend (Next.js)
```bash
cd school-frontend
npm install
npm run dev
```

## 🔑 Credenciais Padrão

Após executar `db:seed`, você pode usar:

| Usuário | Email | Senha | Perfil |
|---------|--------|--------|---------|
| Administrador | admin@escola.com | senha123 | Admin |
| Financeiro | financeiro@escola.com | senha123 | Financeiro |
| Professor | maria@escola.com | senha123 | Professor |
| Responsável | carlos@email.com | senha123 | Responsável |

## 📱 Telas Principais

### Dashboard
- Visão geral financeira
- Mensalidades pendentes
- Transações recentes
- Estatísticas gerais

### Gestão de Alunos
- Lista completa de alunos
- Formulário de cadastro/edição
- Visualização de detalhes
- Histórico acadêmico

### Dashboard Financeiro
- Resumo mensal de receitas/despesas
- Gráficos de acompanhamento
- Lista de pendências
- Controle de fluxo de caixa

## 🗄️ Estrutura do Banco

### Principais Tabelas
- `users` - Usuários do sistema
- `students` - Alunos
- `teachers` - Professores  
- `guardians` - Responsáveis
- `school_classes` - Turmas
- `subjects` - Matérias
- `attendances` - Frequência
- `grades` - Notas
- `tuitions` - Mensalidades
- `salaries` - Salários
- `financial_accounts` - Contas financeiras

## 🔧 Comandos Úteis

### Backend
```bash
# Executar testes
rails test

# Console Rails
rails console

# Verificar rotas
rails routes

# Reset do banco
rails db:drop db:create db:migrate db:seed
```

### Frontend
```bash
# Build para produção
npm run build

# Linting
npm run lint

# Análise de tipos
npx tsc --noEmit
```

### Docker
```bash
# Ver logs
docker-compose logs -f

# Resetar containers
docker-compose down -v
docker-compose up -d

# Bash no container da API
docker-compose exec api bash
```

## 📁 Estrutura de Arquivos

```
school-system/
├── school-api/          # Backend Rails
│   ├── app/
│   │   ├── controllers/ # Controllers da API
│   │   ├── models/      # Models do negócio
│   │   ├── services/    # Lógica de negócio
│   │   └── policies/    # Autorização
│   ├── db/
│   │   ├── migrate/     # Migrations
│   │   └── seeds.rb     # Dados iniciais
│   └── config/          # Configurações
├── school-frontend/     # Frontend Next.js
│   ├── src/
│   │   ├── app/         # Páginas (App Router)
│   │   ├── components/  # Componentes React
│   │   ├── hooks/       # React Hooks customizados
│   │   ├── lib/         # Utilitários
│   │   └── types/       # Tipos TypeScript
│   └── public/          # Arquivos estáticos
└── docker-compose.yml   # Orquestração Docker
```

## 🚀 Deploy

### Backend (Railway/Render/Heroku)
1. Configure as variáveis de ambiente
2. Faça deploy do diretório `school-api`
3. Execute `rails db:migrate db:seed`

### Frontend (Vercel)
1. Configure `NEXT_PUBLIC_API_URL`
2. Faça deploy do diretório `school-frontend`

## 🤝 Contribuição

1. Fork o projeto
2. Crie sua feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo [LICENSE](LICENSE) para detalhes.

## 📞 Suporte

Para suporte ou dúvidas:
- Abra uma issue no GitHub
- Consulte a documentação no arquivo `CLAUDE.md`

---

Desenvolvido com ❤️ para facilitar a gestão escolar infantil.# sistema-escolar
