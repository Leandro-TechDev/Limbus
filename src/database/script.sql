CREATE SCHEMA IF NOT EXISTS Limbus;
USE Limbus;
SHOW TABLES;

CREATE TABLE IF NOT EXISTS livro (
  id INT PRIMARY KEY AUTO_INCREMENT,
  titulo VARCHAR(45) NULL,
  autor VARCHAR(100) NULL,
  urlCapa VARCHAR(255) NULL,
);

CREATE TABLE IF NOT EXISTS personagem (
  id INT PRIMARY KEY,
  nome VARCHAR(50) NULL,
  descricaoLivro VARCHAR(255) NULL,
  descricaoJogo VARCHAR(255) NULL,
  livro_id INT NOT NULL UNIQUE,
  CONSTRAINT fk_Personagem_livro
    FOREIGN KEY (livro_id) REFERENCES livro(id)
);

CREATE TABLE IF NOT EXISTS usuario (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(150) NOT NULL,
  email VARCHAR(150) UNIQUE NOT NULL,
  senha VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS tema (
  id INT PRIMARY KEy AUTO_INCREMENT,
  descricao VARCHAR(30) NULL
);

CREATE TABLE IF NOT EXISTS livro_tema (
  livro_id INT NOT NULL,
  tema_id INT NOT NULL,
  PRIMARY KEY (livro_id, tema_id),
  CONSTRAINT temas_has_livro
    FOREIGN KEY (livro_id) REFERENCES livro (id),
  CONSTRAINT livro_has_temas
    FOREIGN KEY (tema_id) REFERENCES tema (id)
);

CREATE TABLE IF NOT EXISTS usuario_livro (
  usuario_id INT NOT NULL,
  livro_id INT NOT NULL,
  nota INT NULL,
  PRIMARY KEY (usuario_id, livro_id),
  CONSTRAINT fkUser
    FOREIGN KEY (usuario_id) REFERENCES usuario (id),
  CONSTRAINT fkLivro
    FOREIGN KEY (livro_id) REFERENCES livro (id)
);

CREATE TABLE IF NOT EXISTS usuario_personagem (
  usuario_id INT NOT NULL,
  personagem_id INT NOT NULL,
  nota INT NULL,
  curiosidade INT NULL,
  PRIMARY KEY (usuario_id, personagem_id),
  CONSTRAINT fkUsuario_personagem
    FOREIGN KEY (usuario_id) REFERENCES usuario (id),
  CONSTRAINT fkPersonagem_usuario
    FOREIGN KEY (personagem_id) REFERENCES personagem (id)
);

CREATE TABLE IF NOT EXISTS personagem_tema (
  tema_id INT NOT NULL,
  personagem_id INT NOT NULL,
  PRIMARY KEY (tema_id, personagem_id),
  CONSTRAINT fkTema_personagem
    FOREIGN KEY (tema_id) REFERENCES tema (id),
  CONSTRAINT fkPersonagem_tema
    FOREIGN KEY (personagem_id) REFERENCES personagem (id)
);

INSERT INTO livro (id, titulo, autor, urlCapa) VALUES
(1, 'Asas', 'Yi Sang', NULL),
(2, 'Fausto', 'Johann Wolfgang von Goethe', NULL),
(3, 'Dom Quixote', 'Miguel de Cervantes', NULL),
(4, 'O Biombo do Inferno', 'Ryūnosuke Akutagawa', NULL),
(5, 'O Estrangeiro', 'Albert Camus', NULL),
(6, 'O Sonho da Câmara Vermelha', 'Cao Xueqin', NULL),
(7, 'O Morro dos Ventos Uivantes', 'Emily Brontë', NULL),
(8, 'Moby Dick', 'Herman Melville', NULL),
(9, 'Crime e Castigo', 'Fiódor Dostoiévski', NULL),
(10, 'Demian', 'Hermann Hesse', NULL),
(11, 'Odisseia', 'Homero', NULL),
(12, 'A Metamorfose', 'Franz Kafka', NULL);

UPDATE livro SET urlCapa = 'https://m.media-amazon.com/images/I/71H2EVaUcpL._UF1000,1000_QL80_.jpg' WHERE id = 1;
UPDATE livro SET urlCapa = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTUP_9RkFf8FxplAWFmlobF49mHr74dAlzXQ6vboxMVxcYG5DvT6RQiLgB-&s=10' WHERE id = 2;
UPDATE livro SET urlCapa = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS48RUMz001MghfK-EuQl3SRJ4ZTdF2iF_6CcxGKjTENuBAK8YeyKRy-I6k&s=10' WHERE id = 3;
UPDATE livro SET urlCapa = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTPWy3Kv91k_t3br9sZkx1Y-TIrzCq1Zl8yaoJ9n-0egdBQj4qYRyWhYmE&s=10' WHERE id = 4;
UPDATE livro SET urlCapa = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSPoJQVEdEwXzkZRiAExeR8QfI_SQ9GOovhQoUQV36_I8EpIz_5QUITBeRV&s=10' WHERE id = 5;
UPDATE livro SET urlCapa = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTu_xZGjUI0_3rFEHXeQTJ07jo5zKB8HNZ4EMJDV6A9lw&s=10' WHERE id = 6;
UPDATE livro SET urlCapa = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSGmid4EFvytTAiHam3tE0RSfaRHiqpm-kViqpYR1YyGA&s=10' WHERE id = 7;
UPDATE livro SET urlCapa = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQZlgVASrUVojQaOQT7P5IUff_qCcGHAsECC2C6vMfr51V9oekdIm9VVaU&s=10' WHERE id = 8;
UPDATE livro SET urlCapa = 'https://m.media-amazon.com/images/I/71Luuh7CQ9L._AC_UF1000,1000_QL80_.jpg' WHERE id = 9;
UPDATE livro SET urlCapa = 'https://m.media-amazon.com/images/I/71hwuNdwQpL.jpg' WHERE id = 10;
UPDATE livro SET urlCapa = 'https://m.media-amazon.com/images/I/71auePo1a8L.jpg' WHERE id = 11;
UPDATE livro SET urlCapa = 'https://m.media-amazon.com/images/I/41F0RAVsNsL._AC_UF1000,1000_QL80_.jpg' WHERE id = 12;

INSERT INTO personagem (id, nome, descricaoLivro, livro_id) VALUES
(1, 'Yi Sang', 'Protagonista de "Asas": um homem recluso e entediado, que vive à custa da esposa e busca algum sentido para a própria existência.', 1),
(2, 'Faust', 'Erudito insatisfeito com os limites do saber humano, que faz um pacto com Mefistófeles em troca de conhecimento e experiência ilimitados.', 2),
(3, 'Dom Quixote', 'Fidalgo que enlouquece lendo romances de cavalaria e sai pelo mundo como cavaleiro andante, acompanhado do escudeiro Sancho Pança.', 3),
(4, 'Ryoshu', 'Baseada em Yoshihide, pintor obcecado pela perfeição que sacrifica tudo, até a própria filha, para concluir sua obra-prima.', 4),
(5, 'Meursault', 'Homem indiferente às convenções sociais que comete um assassinato e é julgado mais por sua frieza do que pelo crime.', 5),
(6, 'Hong Lu', 'Baseado em Jia Baoyu, jovem herdeiro de uma família nobre em declínio, dividido entre o amor e o destino.', 6),
(7, 'Heathcliff', 'Órfão adotado cuja paixão por Catherine Earnshaw e o desejo de vingança acabam consumindo duas famílias.', 7),
(8, 'Ishmael', 'Marinheiro e narrador que embarca no baleeiro Pequod e testemunha a obsessão do capitão Ahab pela baleia branca.', 8),
(9, 'Rodion', 'Rodion Raskólnikov, estudante pobre que mata uma agiota acreditando que o crime se justifica e é consumido pela culpa.', 9),
(10, 'Sinclair', 'Emil Sinclair, garoto dividido entre o mundo da luz e o das sombras, guiado pelo enigmático Demian.', 10),
(11, 'Outis', 'Baseada em Odisseu, que se apresenta ao ciclope Polifemo como "Ninguém" e enfrenta uma longa jornada de volta para casa.', 11),
(12, 'Gregor', 'Gregor Samsa, caixeiro-viajante que acorda transformado em um inseto monstruoso e é isolado pela própria família.', 12);

UPDATE personagem SET descricaoJogo = 'Sinner nº 1. Sarcástico, preguiçoso e sempre com uma resposta afiada na ponta da língua. Por trás da pose de quem não liga para nada, há alguém que observa tudo e se importa com o grupo mais do que gostaria de admitir.' WHERE id = 1;
UPDATE personagem SET descricaoJogo = 'Sinner nº 2. Autoproclamada a maior gênio do mundo, e faz questão de lembrar todo mundo disso. Vaidosa e provocadora, esconde sob a arrogância um passado pesado e uma ligação profunda com o ônibus que leva a equipe pelo inferno.' WHERE id = 2;
UPDATE personagem SET descricaoJogo = 'Sinner nº 3. Fala como cavaleira de romance e enxerga cada missão como uma grande aventura heroica. Seu entusiasmo exagerado rende situações cômicas, mas por trás dele há uma vontade sincera de proteger os mais fracos.' WHERE id = 3;
UPDATE personagem SET descricaoJogo = 'Sinner nº 4. Artista de olhar frio e língua afiada, vive em busca da próxima grande inspiração. Para ela, a arte vem antes de tudo, inclusive das pessoas ao redor, e é isso que a torna fascinante e imprevisível.' WHERE id = 4;
UPDATE personagem SET descricaoJogo = 'Sinner nº 5. Calmo, inexpressivo e quase impossível de abalar. Encara até as situações mais absurdas com a mesma serenidade, e cabe a quem convive com ele descobrir o que realmente se passa por trás desse silêncio.' WHERE id = 5;
UPDATE personagem SET descricaoJogo = 'Sinner nº 6. Jovem de modos elegantes e espírito leve, que parece tratar a viagem como um passeio divertido. Seu bom humor e sua língua solta disfarçam um olhar atento ao que acontece ao redor.' WHERE id = 6;
UPDATE personagem SET descricaoJogo = 'Sinner nº 7. Temperamental, de pavio curto e sem papas na língua, resolve quase tudo no grito ou no soco. Mas quem ganha sua lealdade descobre alguém capaz de enfrentar o mundo inteiro para protegê-lo.' WHERE id = 7;
UPDATE personagem SET descricaoJogo = 'Sinner nº 8. A mais paciente do grupo, e também a mais sobrecarregada. Entre brigas, bagunças e decisões duvidosas dos colegas, tenta manter a ordem, até o dia em que a paciência chega ao limite.' WHERE id = 8;
UPDATE personagem SET descricaoJogo = 'Sinner nº 9. Direta, impulsiva e quase sempre com fome. Age primeiro e pensa depois, mas carrega consigo um peso de culpa que nem toda a sua pose durona consegue esconder por muito tempo.' WHERE id = 9;
UPDATE personagem SET descricaoJogo = 'Sinner nº 10. O mais jovem da tripulação: tímido, ansioso e muito inseguro. Ainda procura seu lugar no grupo, mas sua vontade de crescer e de provar seu valor o leva a encarar desafios maiores que ele.' WHERE id = 10;
UPDATE personagem SET descricaoJogo = 'Sinner nº 11. Calma, observadora e estratégica, pensa três passos à frente enquanto os outros ainda discutem. Fala pouco sobre si mesma, e esse mistério faz dela uma das integrantes mais difíceis de decifrar.' WHERE id = 11;
UPDATE personagem SET descricaoJogo = 'Sinner nº 12. Reservado e trabalhador, faz o que lhe pedem sem reclamar e quase nunca é notado. Esse jeito discreto esconde alguém que sente tudo intensamente e só precisa de um motivo para se abrir.' WHERE id = 12;


INSERT INTO tema (descricao) VALUES
('Solidão'),
('Alienação'),
('Identidade'),
('Ambição'),
('Pacto e tentação'),
('Loucura'),
('Idealismo'),
('Arte'),
('Obsessão'),
('Sacrifício'),
('Absurdo'),
('Amor'),
('Destino'),
('Vingança'),
('Jornada'),
('Culpa'),
('Redenção'),
('Dualidade'),
('Família'),
('Decadência'),
('Moralidade');

INSERT INTO livro_tema (livro_id, tema_id) VALUES
(1, 1), (1, 2), (1, 3),
(2, 4), (2, 5), (2, 17),
(3, 6), (3, 7), (3, 15),
(4, 8), (4, 9), (4, 10),
(5, 11), (5, 2), (5, 21),
(6, 12), (6, 13), (6, 20),
(7, 12), (7, 14), (7, 9),
(8, 9), (8, 14), (8, 15),
(9, 16), (9, 21), (9, 17),
(10, 3), (10, 18),(10, 15),
(11, 15),(11, 3), (11, 19),
(12, 2), (12, 19),(12, 3);

INSERT INTO personagem_tema (personagem_id, tema_id) VALUES
(1, 1), (1, 2), (1, 3),
(2, 4), (2, 5), (2, 17),
(3, 6), (3, 7), (3, 15),
(4, 8), (4, 9), (4, 10),
(5, 11), (5, 2), (5, 21),
(6, 12), (6, 13), (6, 20),
(7, 12), (7, 14), (7, 9),
(8, 15), (8, 1), (8, 14),
(9, 16), (9, 21), (9, 17),
(10, 3), (10, 18),(10, 15),
(11, 15),(11, 3), (11, 19),
(12, 2), (12, 19),(12, 3);