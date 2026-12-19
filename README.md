<div align="center">

<img src="public/assets/Limbus_logo_feather.png" width="100px">

# Limbus

**Conheça o universo de Limbus Company** — site interativo sobre os personagens e as obras que os inspiraram
<br>
[![Node.js](https://img.shields.io/badge/Node.js-339933?style=for-the-badge&logo=nodedotjs&logoColor=white)](https://nodejs.org/) [![Express.js](https://img.shields.io/badge/Express.js-000000?style=for-the-badge&logo=express&logoColor=white)](https://expressjs.com/) [![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/) [![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black)](https://developer.mozilla.org/pt-BR/docs/Web/JavaScript) [![HTML5](https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white)](https://developer.mozilla.org/pt-BR/docs/Web/HTML) [![CSS3](https://img.shields.io/badge/CSS3-1572B6?style=for-the-badge&logo=css3&logoColor=white)](https://developer.mozilla.org/pt-BR/docs/Web/CSS) [![Git](https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white)](https://git-scm.com/)

##### [Sobre](#-sobre) • [Instalação](#-instalação) • [Funcionalidades](#-funcionalidades) • [Tecnologias](#-tecnologias) • [Arquitetura](#-arquitetura) • [Banco de dados](#-banco-de-dados) • [Uso](#-uso) • [API](#-api) • [Estrutura](#-estrutura-do-projeto) • [Próximos passos](#-próximos-passos)

</div>

---

## 📖 Sobre

O **Limbus** é um site sobre o jogo **Limbus Company**, da Project Moon, desenvolvido como projeto individual de Pesquisa & Inovação (PI) na [São Paulo Tech School](https://www.sptech.school/), no curso de Ciência da Computação (turma 1CCOK, 1º semestre).

O tema nasceu de um passion project: a história do jogo recompensa quem se aprofunda nela, e a ideia é compartilhar a grandeza desse universo com quem ainda não conhece. O foco do site está nos **personagens** (os Sinners) e nas **obras literárias** que os inspiraram.

O site é pensado para ser amigável com quem **nunca jogou**. Por isso, as interações não exigem conhecimento prévio do jogo (nada de quiz de conhecimento): o visitante avalia a curiosidade por personagens, dá notas e indica os livros que já leu.

---

## 📦 Instalação

#### Pré-requisitos

- [Node.js](https://nodejs.org/)
- [MySQL Server](https://dev.mysql.com/downloads/mysql/) (local ou em VM Linux)
- [Git](https://git-scm.com/)

#### 1. Clone o repositório

```bash
git clone https://github.com/Leandro-TechDev/Limbus.git
cd Limbus
```

#### 2. Instale as dependências

```bash
npm install
```

#### 3. Configure o banco de dados

Execute o script SQL no seu servidor MySQL:

```bash
mysql -u root -p < src/database/script.sql
```

Isso cria o banco `Limbus` com as tabelas e popula livros, personagens, temas e suas ligações.

#### 4. Configure as variáveis de ambiente

Crie um arquivo `.env` na raiz do projeto. Para desenvolvimento, use um `.env.dev` com o mesmo formato:

```env
AMBIENTE_PROCESSO=desenvolvimento

# Banco de dados
DB_HOST=localhost
DB_DATABASE=Limbus
DB_USER=seu_usuario_mysql
DB_PASSWORD='sua_senha_mysql'
DB_PORT=3306

# Servidor da aplicação
APP_PORT=3333
APP_HOST=localhost
```

> Se a senha tiver caracteres especiais, coloque-a entre aspas simples.

O ambiente é escolhido nas duas primeiras linhas do `app.js`: `desenvolvimento` lê o `.env.dev` (banco local) e `producao` lê o `.env` (banco remoto).

#### 5. Inicie a aplicação

**Produção:**
```bash
npm start
```

**Desenvolvimento (com hot reload):**
```bash
npm run dev
```

#### 6. Acesse no navegador

```
http://localhost:3333
```

(use a porta definida em `APP_PORT`)

---

## ✨ Funcionalidades

### 🏠 Home
- Página de apresentação com as seções **A Cidade**, **Limbus Company**, **Os Distritos** e **As Asas**
- Apresentação dos personagens com a descrição no livro e no jogo
- Navegação para cadastro e login

### 🔐 Cadastro e Login
- Cadastro de usuário (nome, email e senha)
- Login com email e senha
- Sessão do usuário mantida no navegador

### 🧑‍🤝‍🧑 Personagens
- Página com os 12 Sinners e o livro que inspirou cada um
- **Nota** do personagem e **curiosidade** por ele
- Se o usuário já avaliou, a nota é atualizada em vez de duplicada
- Temas associados a cada personagem

### 📚 Livros
- Página com as obras literárias que inspiraram os personagens
- **Nota** e **descrição** (opinião) do usuário para cada livro
- Temas associados a cada livro

### 📊 Dashboard
Gráficos feitos com [Chart.js](https://www.chartjs.org/):
- Avaliações dos personagens (barras)
- Avaliações dos livros (barras)
- Distribuição dos livros (rosca)
- Temas mais recorrentes nas avaliações do usuário

---

## 🛠 Tecnologias

| Camada | Tecnologia | Descrição |
|---|---|---|
| **Frontend** | HTML5, CSS3, JavaScript | Interface web sem frameworks |
| **Gráficos** | [Chart.js](https://www.chartjs.org/) | Visualizações do dashboard (via CDN) |
| **Backend** | [Node.js](https://nodejs.org/) + [Express.js](https://expressjs.com/) | Servidor web e API REST |
| **Banco de Dados** | [MySQL](https://www.mysql.com/) com `mysql2` | Persistência de dados |
| **Servidor de banco** | VM Linux | Servidor isolado, usado só para o banco |
| **Versionamento** | [Git](https://git-scm.com/) + [GitHub](https://github.com/) | Controle de versão |
| **Gestão** | Trello (Kanban) | Metodologia ágil |

### Dependências Node.js

```json
{
  "cors": "^2.8.5",
  "dotenv": "^16.4.5",
  "express": "^4.17.1",
  "mysql2": "^3.9.4",
  "nodemon": "^2.0.7"
}
```

---

## 🏗 Arquitetura

O projeto segue o fluxo **front → back → banco**:

```
┌─────────────────────────────────────────────────────────────┐
│                         CLIENTE                             │
│                  Navegador (HTTP)                           │
└─────────────────────────────┬───────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                      SERVIDOR WEB                           │
│                                                             │
│  ┌──────────────┐        ┌────────────────────────────┐     │
│  │  HTML/CSS/JS │        │  Express.js (API REST)     │     │
│  │   (public/)  │        │  routes → controllers →    │     │
│  └──────────────┘        │  models                    │     │
│                          └──────────────┬─────────────┘     │
└─────────────────────────────────────────┼───────────────────┘
                                          │ consultas SQL
                                          ▼
┌─────────────────────────────────────────────────────────────┐
│                    SERVIDOR DE BANCO                        │
│                  MySQL (VM Linux)                           │
└─────────────────────────────────────────────────────────────┘
```

### Organização do backend

```
src/
├── routes/        ← Endpoints HTTP
├── controllers/   ← Recebe a requisição e valida os dados
├── models/        ← Consultas SQL
└── database/      ← Conexão MySQL e script do banco
```

---

## 🗄 Banco de Dados

### Tabelas

Tabelas que existem antes do visitante (conteúdo fixo do site): `livro`, `personagem` e `tema`, com as ligações `livro_tema` e `personagem_tema`.
Tabelas que passam a existir com a ação no site: `usuario`, `usuario_livro` e `usuario_personagem`.

```
Limbus
├── usuario              (id, nome, email, senha)
├── livro                (id, titulo, autor, urlCapa)
├── personagem           (id, nome, descricaoLivro, descricaoJogo, livro_id)
├── tema                 (id, descricao)
├── livro_tema           (livro_id, tema_id)
├── personagem_tema      (personagem_id, tema_id)
├── usuario_livro        (usuario_id, livro_id, nota, descricao)
└── usuario_personagem   (usuario_id, personagem_id, nota, curiosidade)
```

### Views usadas pela API

- `userAcesso`: dados do usuário usados no login
- `temasRecorrentes`: temas mais recorrentes nas avaliações de cada usuário

---

## 🚀 Uso

### Fluxo principal

1. **Acesse a Home** e conheça a cidade, o jogo e os personagens
2. **Cadastre-se** e faça **login**
3. Na página de **Personagens**, marque a curiosidade e dê notas
4. Na página de **Livros**, avalie as obras que inspiraram os personagens
5. Abra o **Dashboard** para ver seus gráficos e os temas mais recorrentes

---

## 🔌 API

Base URL: `http://localhost:{APP_PORT}`

### Usuários

| Método | Endpoint | Descrição | Body |
|---|---|---|---|
| `POST` | `/usuarios/cadastrar` | Cadastra novo usuário | `{ nameServer, mailServer, senhaServer }` |
| `POST` | `/usuarios/autenticar` | Autentica usuário | `{ emailServer, senhaServer }` |

### Personagens

| Método | Endpoint | Descrição | Body |
|---|---|---|---|
| `GET` | `/personagens/:id` | Lista os personagens com a avaliação do usuário (`:id` = id do usuário) | — |
| `GET` | `/personagens/sinner/:id` | Dados de um Sinner e do livro que o inspirou | — |
| `POST` | `/personagens/avaliacoes` | Registra ou atualiza nota e curiosidade | `{ usuarioId, personagemId, nota, curiosidade }` |

### Livros

| Método | Endpoint | Descrição | Body |
|---|---|---|---|
| `GET` | `/livros/:id` | Lista os livros com a avaliação do usuário (`:id` = id do usuário) | — |
| `POST` | `/livros/avaliacoes` | Registra ou atualiza nota e descrição | `{ usuarioId, livroId, nota, descricao }` |

### Temas

| Método | Endpoint | Descrição | Body |
|---|---|---|---|
| `GET` | `/temas/temas/:id` | Temas de um personagem | — |
| `GET` | `/temas/recorrentes/:id` | Temas mais recorrentes do usuário (`:id` = id do usuário) | — |

---

## 📁 Estrutura do Projeto

```
Limbus/
│
├── app.js                       # Entry point — configura Express e rotas
├── package.json
├── .env.dev                     # Variáveis de ambiente (não versionado)
├── LICENSE
│
├── src/
│   ├── routes/                  # livros, personagens, temas, usuarios
│   ├── controllers/
│   ├── models/
│   └── database/
│       ├── config.js            # Conexão MySQL
│       └── script.sql           # Banco, tabelas e dados iniciais
│
└── public/                      # Front-end servido pelo Express
    ├── index.html               # Home
    ├── script.js
    ├── style.css
    ├── login/                   # Tela de login
    ├── cad/                     # Tela de cadastro
    ├── app/                     # Área logada
    │   ├── index.html           # Dashboard
    │   ├── characters.html      # Personagens
    │   ├── books.html           # Livros
    │   ├── js/
    │   └── style/
    ├── assets/                  # Imagens, banners, cards e vídeos
    └── fonts/
```

---

## ⚠️ Limitações e Exclusões

Decisões de escopo tomadas durante o projeto:

- Quiz de conhecimento sobre o jogo (descartado, o site deve ser amigável para quem não conhece)
- Avaliação da aparência dos personagens
- Avaliação do interesse no jogo em si
- Avaliação de conceitos do universo (fora do modelo final)
- Mais de um livro por personagem (considera-se só a maior inspiração)

---

## 🔮 Próximos Passos

> Preencha com o que você pretende fazer depois do semestre.

1. Re-estilização da dashboard
2. Frontend em Next.js
3. Self-hosting

---

## 📄 Licença

Este projeto está sob a licença **MIT**. Veja o arquivo [LICENSE](./LICENSE) para mais detalhes.

---

## 👨‍💻 Autor

**Leandro**

[![GitHub](https://img.shields.io/badge/GitHub-Leandro--TechDev-181717?style=flat-square&logo=github)](https://github.com/Leandro-TechDev)

---

<div align="center">

Projeto acadêmico individual — São Paulo Tech School — 2026
<br>
*Limbus Company e seus personagens pertencem à Project Moon. Este é um projeto feito por fã, sem fins comerciais.*

</div>