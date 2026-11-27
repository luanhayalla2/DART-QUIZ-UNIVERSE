# DART QUIZ UNIVERSE

## 🎯 Visão geral

**DART QUIZ UNIVERSE** é um aplicativo de linha de comando (CLI) desenvolvido em **Dart** que oferece quizzes interativos em diversas categorias temáticas. O jogo inclui múltiplos modos de partida, um sistema de progressão com XP, moedas e ranking persistido, além de uma interface colorida utilizando códigos ANSI.

---

## 📦 Funcionalidades principais

- **Categorias**: Geral, Gamer, Futebol, Tecnologia, entre outras (≥10 perguntas por categoria).
- **Modos de jogo**:
  - `Clássico` – todas as perguntas da categoria.
  - `Sobrevivência` – o jogo termina ao primeiro erro (placeholder).
  - `Desafio` – futuro: limite de tempo ou pontuação alvo.
  - `Aleatório` – perguntas embaralhadas (placeholder).
  - `Duelo` – jogador vs IA (placeholder).
- **Progressão**: XP, moedas, conquistas e ranking armazenados em `ranking.json`.
- **UI aprimorada**: cores ANSI, mensagens em negrito e avisos.
- **Testes automatizados**: cobertura completa de serviços e lógica de jogo.
- **CI/CD**: workflow GitHub Actions para análise, teste e publicação.

---

## 🛠️ Tecnologias

- **Dart SDK ≥3.5**
- **Pub** – gerenciamento de dependências
- **Test** – framework de testes unitários
- **ANSI Escape Codes** – UI no terminal
- **GitHub Actions** – CI automatizada

---

## 📂 Estrutura do projeto

```
DART QUIZ UNIVERSE/
│   README.md                 # <‑‑ este arquivo
│   pubspec.yaml              # definição do pacote
│   .gitignore                # arquivos a ignorar no Git
│
├───bin/
│       dart_quiz_universe.dart   # ponto de entrada da aplicação
│
├───lib/
│   ├───models/
│   │       jogador.dart
│   │       pergunta.dart
│   │       modo_jogo.dart
│   │       ranking.dart
│   ├───services/
│   │       quiz_service.dart
│   │       ranking_service.dart
│   │       survival_mode.dart      # placeholder
│   │       challenge_mode.dart     # placeholder
│   │       random_mode.dart        # placeholder (a criar)
│   │       duel_mode.dart          # placeholder (a criar)
│   ├───data/
│   │       banco_perguntas.dart
│   └───utils/
│           ansi_colors.dart
│           validacao.dart
│           persistence.dart
│
└───test/
        quiz_service_test.dart
        ranking_service_test.dart
        survival_mode_test.dart
        ...
```

---

## 🚀 Instalação

1. **Instale o Dart SDK** – siga as instruções oficiais ([dart.dev/get-dart](https://dart.dev/get-dart)) ou use um gerenciador de pacotes (`choco install dart-sdk -y` ou `scoop install dart`).
2. **Clone o repositório** e abra o diretório do projeto:

   ```bash
   git clone <URL-DO-REPOSITORIO>
   cd DART-QUIZ-UNIVERSE
   ```

3. **Instale as dependências**:

   ```bash
   dart pub get
   ```

4. **(Opcional) Abra um terminal novo** para garantir que o comando `dart` esteja no `PATH`.

---

## ▶️ Como usar

```bash
# Analisar o código
dart analyze

# Executar os testes
dart test

# Iniciar o quiz
dart run bin/dart_quiz_universe.dart
```

O programa solicitará o nome do jogador, a escolha do modo e então apresentará as perguntas.

---

## 🤝 Contribuição

1. **Fork** o repositório.
2. Crie uma branch para sua feature:

   ```bash
   git checkout -b minha-feature
   ```

3. Siga as diretrizes de estilo (`dart format .`, `dart analyze`).
4. Atualize/adicione testes conforme necessário.
5. Abra um **Pull Request** descrevendo as mudanças.

---

## 📄 Licença

Este projeto está licenciado sob a **MIT License** – veja o arquivo `LICENSE` para detalhes.

---

## 📧 Contato

- **Autor:** *[Luã Hayalla]*
- **E‑mail:** *<luanhayalla2.email@exemplo.com>*
- **GitHub:** *<https://github.com/seu-usuario/DART-QUIZ-UNIVERSE>*

---

*Desenvolvido com ❤️ usando Dart.*
