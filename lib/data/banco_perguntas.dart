import 'package:dart_quiz_universe/models/pergunta.dart';

class BancoPerguntas {
  // Categoria Geral (exemplo já usado no main)
  static final List<Pergunta> perguntasGeral = [
    Pergunta(
      enunciado: 'Qual a capital da França?',
      alternativas: ['A) Paris', 'B) Londres', 'C) Roma', 'D) Berlim'],
      correta: 'A',
      dificuldade: Dificuldade.facil,
    ),
    Pergunta(
      enunciado: 'Quem escreveu "Dom Quixote"?',
      alternativas: ['A) Cervantes', 'B) Shakespeare', 'C) Tolstoy', 'D) Machado de Assis'],
      correta: 'A',
      dificuldade: Dificuldade.facil,
    ),
    // ... adiciona mais 8 perguntas para atingir 10
    Pergunta(
      enunciado: 'Qual a linguagem de programação utilizada neste projeto?',
      alternativas: ['A) Java', 'B) Dart', 'C) Python', 'D) C#'],
      correta: 'B',
      dificuldade: Dificuldade.facil,
    ),
    Pergunta(
      enunciado: 'Qual o elemento químico com símbolo Au?',
      alternativas: ['A) Prata', 'B) Ouro', 'C) Alumínio', 'D) Cobre'],
      correta: 'B',
      dificuldade: Dificuldade.media,
    ),
    Pergunta(
      enunciado: 'Qual o maior planeta do Sistema Solar?',
      alternativas: ['A) Terra', 'B) Marte', 'C) Júpiter', 'D) Saturno'],
      correta: 'C',
      dificuldade: Dificuldade.media,
    ),
    Pergunta(
      enunciado: 'Em que ano o Brasil foi descoberto pelos portugueses?',
      alternativas: ['A) 1492', 'B) 1500', 'C) 1519', 'D) 1542'],
      correta: 'B',
      dificuldade: Dificuldade.media,
    ),
    Pergunta(
      enunciado: 'Qual a fórmula química da água?',
      alternativas: ['A) H2O', 'B) CO2', 'C) O2', 'D) NaCl'],
      correta: 'A',
      dificuldade: Dificuldade.facil,
    ),
    Pergunta(
      enunciado: 'Quem pintou a Mona Lisa?',
      alternativas: ['A) Van Gogh', 'B) Picasso', 'C) Da Vinci', 'D) Michelangelo'],
      correta: 'C',
      dificuldade: Dificuldade.facil,
    ),
    Pergunta(
      enunciado: 'Qual é o valor de π (pi) aproximado?',
      alternativas: ['A) 2.14', 'B) 3.14', 'C) 4.14', 'D) 5.14'],
      correta: 'B',
      dificuldade: Dificuldade.facil,
    ),
    Pergunta(
      enunciado: 'Qual o criador do Linux?',
      alternativas: ['A) Bill Gates', 'B) Steve Jobs', 'C) Linus Torvalds', 'D) Mark Zuckerberg'],
      correta: 'C',
      dificuldade: Dificuldade.facil,
    ),
  ];

  // Quiz Gamer (exemplo com 10 perguntas)
  static final List<Pergunta> perguntasGamer = [
    Pergunta(
      enunciado: 'Qual é o nome completo de "Minecraft"?',
      alternativas: ['A) Mine Craft', 'B) Minecraft: The Game', 'C) Minecraft', 'D) MineCrafter'],
      correta: 'C',
      dificuldade: Dificuldade.facil,
    ),
    Pergunta(
      enunciado: 'Qual o principal vilão da série GTA V?',
      alternativas: ['A) Trevor', 'B) Michael', 'C) Franklin', 'D) Devin'],
      correta: 'D',
      dificuldade: Dificuldade.media,
    ),
    Pergunta(
      enunciado: 'Em qual plataforma surgiu o Roblox?',
      alternativas: ['A) PlayStation', 'B) Xbox', 'C) PC', 'D) Nintendo Switch'],
      correta: 'C',
      dificuldade: Dificuldade.facil,
    ),
    Pergunta(
      enunciado: 'Qual é o nome da moeda virtual usada em Free Fire?',
      alternativas: ['A) Diamonds', 'B) Coins', 'C) Gold', 'D) Emeralds'],
      correta: 'A',
      dificuldade: Dificuldade.media,
    ),
    Pergunta(
      enunciado: 'Qual a geração da PlayStation 5?',
      alternativas: ['A) 7', 'B) 8', 'C) 9', 'D) 10'],
      correta: 'C',
      dificuldade: Dificuldade.media,
    ),
    Pergunta(
      enunciado: 'Qual console da Nintendo foi lançado em 2017?',
      alternativas: ['A) Wii U', 'B) Switch', 'C) 3DS', 'D) GameCube'],
      correta: 'B',
      dificuldade: Dificuldade.facil,
    ),
    Pergunta(
      enunciado: 'Qual o desenvolvedor original de Minecraft?',
      alternativas: ['A) Mojang', 'B) Epic Games', 'C) Valve', 'D) Ubisoft'],
      correta: 'A',
      dificuldade: Dificuldade.facil,
    ),
    Pergunta(
      enunciado: 'Qual o nome da cidade fictícia em GTA: San Andreas?',
      alternativas: ['A) Los Santos', 'B) Liberty City', 'C) Vice City', 'D) San Fierro'],
      correta: 'A',
      dificuldade: Dificuldade.media,
    ),
    Pergunta(
      enunciado: 'Em que ano foi lançado o primeiro PlayStation?',
      alternativas: ['A) 1992', 'B) 1994', 'C) 1996', 'D) 1998'],
      correta: 'B',
      dificuldade: Dificuldade.media,
    ),
    Pergunta(
      enunciado: 'Qual o nome do personagem principal de Minecraft?',
      alternativas: ['A) Steve', 'B) Alex', 'C) Herobrine', 'D) Notch'],
      correta: 'A',
      dificuldade: Dificuldade.facil,
    ),
  ];

  // Quiz Futebol (exemplo com 10 perguntas)
  static final List<Pergunta> perguntasFutebol = [
    Pergunta(
      enunciado: 'Qual país venceu a Copa do Mundo de 2018?',
      alternativas: ['A) Brasil', 'B) França', 'C) Alemanha', 'D) Argentina'],
      correta: 'B',
      dificuldade: Dificuldade.media,
    ),
    Pergunta(
      enunciado: 'Quem tem o maior número de gols em Copas do Mundo?',
      alternativas: ['A) Pelé', 'B) Ronaldo', 'C) Miroslav Klose', 'D) Messi'],
      correta: 'C',
      dificuldade: Dificuldade.dificil,
    ),
    Pergunta(
      enunciado: 'Qual clube tem mais títulos da Libertadores?',
      alternativas: ['A) Boca Juniors', 'B) River Plate', 'C) Peñarol', 'D) Santos'],
      correta: 'A',
      dificuldade: Dificuldade.media,
    ),
    Pergunta(
      enunciado: 'Em que ano foi fundado o Real Madrid?',
      alternativas: ['A) 1902', 'B) 1905', 'C) 1910', 'D) 1913'],
      correta: 'B',
      dificuldade: Dificuldade.media,
    ),
    Pergunta(
      enunciado: 'Qual a posição do jogador que geralmente usa a camisa número 10?',
      alternativas: ['A) Goleiro', 'B) Zagueiro', 'C) Meio-campo ofensivo', 'D) Atacante'],
      correta: 'C',
      dificuldade: Dificuldade.facil,
    ),
    Pergunta(
      enunciado: 'Qual seleção é conhecida como "A Seleção Canarinho"?',
      alternativas: ['A) Portugal', 'B) Brasil', 'C) Espanha', 'D) Uruguai'],
      correta: 'B',
      dificuldade: Dificuldade.facil,
    ),
    Pergunta(
      enunciado: 'Quem venceu a Bola de Ouro da FIFA em 2022?',
      alternativas: ['A) Luka Modrić', 'B) Lionel Messi', 'C) Cristiano Ronaldo', 'D) Kylian Mbappé'],
      correta: 'B',
      dificuldade: Dificuldade.media,
    ),
    Pergunta(
      enunciado: 'Quantas pessoas estão em campo em um jogo de futebol tradicional?',
      alternativas: ['A) 20', 'B) 22', 'C) 24', 'D) 26'],
      correta: 'B',
      dificuldade: Dificuldade.facil,
    ),
    Pergunta(
      enunciado: 'Qual clube inglês tem o apelido "The Red Devils"?',
      alternativas: ['A) Liverpool', 'B) Manchester United', 'C) Arsenal', 'D) Chelsea'],
      correta: 'B',
      dificuldade: Dificuldade.facil,
    ),
    Pergunta(
      enunciado: 'Quem é o maior artilheiro da história da liga espanhola (La Liga)?',
      alternativas: ['A) Cristiano Ronaldo', 'B) Lionel Messi', 'C) Telê', 'D) Ferenc Puskás'],
      correta: 'B',
      dificuldade: Dificuldade.media,
    ),
  ];

  // Outras categorias (Tecnologia, Cinema & Séries, Ciências, Música, Conhecimentos Gerais, Desafio Surpresa)
  // Para brevidade, apenas exemplificaremos duas categorias adicionais.

  static final List<Pergunta> perguntasTecnologia = [
    Pergunta(
      enunciado: 'Qual empresa desenvolveu a linguagem Dart?',
      alternativas: ['A) Microsoft', 'B) Google', 'C) Apple', 'D) Facebook'],
      correta: 'B',
      dificuldade: Dificuldade.facil,
    ),
    Pergunta(
      enunciado: 'Qual desses frameworks é usado para desenvolvimento web com Dart?',
      alternativas: ['A) AngularDart', 'B) React', 'C) Vue', 'D) Ember'],
      correta: 'A',
      dificuldade: Dificuldade.media,
    ),
    Pergunta(
      enunciado: 'O que significa a sigla AI?',
      alternativas: ['A) Artificial Integration', 'B) Automated Interface', 'C) Artificial Intelligence', 'D) Automated Intelligence'],
      correta: 'C',
      dificuldade: Dificuldade.facil,
    ),
    Pergunta(
      enunciado: 'Qual linguagem é conhecida como "linguagem da web"?',
      alternativas: ['A) Python', 'B) JavaScript', 'C) C++', 'D) Ruby'],
      correta: 'B',
      dificuldade: Dificuldade.facil,
    ),
    Pergunta(
      enunciado: 'Quem criou o sistema operacional Linux?',
      alternativas: ['A) Bill Gates', 'B) Linus Torvalds', 'C) Steve Jobs', 'D) Mark Zuckerberg'],
      correta: 'B',
      dificuldade: Dificuldade.media,
    ),
    Pergunta(
      enunciado: 'Qual é o banco de dados NoSQL da Google Cloud?',
      alternativas: ['A) Firestore', 'B) Bigtable', 'C) CloudSQL', 'D) Datastore'],
      correta: 'A',
      dificuldade: Dificuldade.media,
    ),
    Pergunta(
      enunciado: 'Qual protocolo é usado para troca de e‑mail?',
      alternativas: ['A) FTP', 'B) HTTP', 'C) SMTP', 'D) SSH'],
      correta: 'C',
      dificuldade: Dificuldade.facil,
    ),
    Pergunta(
      enunciado: 'O que significa a sigla IDE?',
      alternativas: ['A) Integrated Development Environment', 'B) Internal Data Exchange', 'C) Internet Development Engine', 'D) Interconnected Device Entity'],
      correta: 'A',
      dificuldade: Dificuldade.facil,
    ),
    Pergunta(
      enunciado: 'Qual linguagem é a base para desenvolvimento de apps Android?',
      alternativas: ['A) Kotlin', 'B) Swift', 'C) Objective‑C', 'D) Dart'],
      correta: 'A',
      dificuldade: Dificuldade.media,
    ),
    Pergunta(
      enunciado: 'Qual padrão de arquitetura separa a aplicação em Model, View e Controller?',
      alternativas: ['A) MVVM', 'B) MVC', 'C) MVP', 'D) MVU'],
      correta: 'B',
      dificuldade: Dificuldade.media,
    ),
  ];

  // Mais categorias podem ser adicionadas seguindo o mesmo padrão.
}
