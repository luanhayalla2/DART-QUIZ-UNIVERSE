# DART QUIZ UNIVERSE

## 🎯 Visão Geral

**DART QUIZ UNIVERSE** é um jogo interativo de perguntas e respostas executado diretamente no terminal (CLI), desenvolvido em **Dart**. O projeto conta com múltiplos modos de jogo, consulta de ranking persistente em JSON, validação estrita de entradas, sistema de pontuação com XP e moedas, além de estilização com cores ANSI.

---

## 📦 Funcionalidades

- **Identificação do Jogador:** Cadastro com validação para impedir nomes vazios.
- **Menu Principal (Opções 0 a 7):**
  - `0 - Sair`: Encerra o jogo.
  - `1 - Clássico`: Joga todas as perguntas cadastradas.
  - `2 - Sobrevivência`: Modo de alta dificuldade *(placeholder - fallback clássico)*.
  - `3 - Desafio`: Modo de tempo/pontuação *(placeholder - fallback clássico)*.
  - `4 - Aleatório`: Perguntas em ordem aleatória *(placeholder - fallback clássico)*.
  - `5 - Duelo`: Confronto direto *(placeholder - fallback clássico)*.
  - `6 - Extra`: Modo especial *(placeholder - fallback clássico)*.
  - `7 - Ver Ranking`: Exibe a tabela de classificação com pontuações, XP e moedas dos jogadores registrados.
- **Validação Rigorosa de Entradas:**
  - **Menu de Modos:** Apenas números de `0` a `7` são aceitos. Qualquer símbolo ou caractere inválido aciona um aviso em vermelho.
  - **Respostas das Perguntas:** Apenas as letras `A`, `B`, `C` ou `D` são aceitas. Números e símbolos são rejeitados com aviso específico: *"Apenas letras (A, B, C ou D) são opções válidas. Números e símbolos não são aceitos"*.
- **Tela de Resultados e Opção de Continuar:**
  - Exibe resumo da partida: acertos, pontuação acumulada e percentual de aproveitamento com classificação de desempenho.
  - Atualiza automaticamente o arquivo `ranking.json`.
  - **Menu pós-resultado:**
    - `1` - Continuar (retorna diretamente à tela de escolha de modo mantendo os pontos acumulados).
    - `0` - Sair da aplicação.

---

## 🛠️ Tecnologias

- **Dart SDK ≥ 3.5**
- **ANSI Escape Codes** para interface colorida no terminal
- **dart:io** e **dart:convert** para I/O e persistência JSON
- **dart test** para testes unitários

---

## 📂 Estrutura do Projeto

```
DART QUIZ UNIVERSE/
│   README.md                 # Documentação do projeto
│   pubspec.yaml              # Dependências e metadados
│   ranking.json              # Base de dados do ranking persistente
│   .gitignore                # Arquivos ignorados pelo Git
│
├───bin/
│       dart_quiz_universe.dart   # Ponto de entrada (Loop principal e menus)
│
├───lib/
│   ├───data/
│   │       banco_perguntas.dart  # Banco com as perguntas e alternativas
│   ├───models/
│   │       jogador.dart          # Modelo de jogador, XP e moedas
│   │       pergunta.dart         # Modelo da pergunta e enum Dificuldade
│   │       modo_jogo.dart        # Enum dos modos de jogo (ASCII)
│   │       ranking.dart          # Modelo dos dados de ranking
│   ├───services/
│   │       quiz_service.dart     # Verificação de respostas e pontuação
│   │       ranking_service.dart  # Persistência e exibição do ranking
│   └───utils/
│           ansi_colors.dart      # Cores e estilização do terminal
│           validacao.dart        # Validador de respostas (A-D)
│           persistence.dart      # Leitor/escritor genérico de JSON
│
└───test/
        dart_quiz_universe_test.dart
```

---

## 🚀 Como Executar

1. **Certifique-se de ter o Dart instalado:**
   ```bash
   dart --version
   ```

2. **Obtenha as dependências:**
   ```bash
   dart pub get
   ```

3. **Verifique o código com o linter:**
   ```bash
   dart analyze
   ```

4. **Inicie o jogo:**
   ```bash
   dart run
   ```

---

## 🎮 Exemplo de Fluxo no Terminal

```text
=== DART QUIZ UNIVERSE ===
Digite seu nome: DevDart

Escolha o modo de jogo:
0 - Sair
1 - Clássico (todas as perguntas)
2 - Sobrevivência
3 - Desafio
4 - Aleatório
5 - Duelo
6 - Extra (placeholder)
7 - Ver Ranking
Opção: 7

=== RANKING GERAL ===
1º - DevDart | Pontos: 50 | XP: 50 | Moedas: 5
2º - Ana | Pontos: 30 | XP: 30 | Moedas: 3
=====================

Pressione Enter para voltar ao menu...
```

---

## 🤝 Contribuição

1. Faça um Fork do projeto.
2. Crie uma branch para sua funcionalidade: `git checkout -b feature/novo-modo`.
3. Garanta que o código siga as boas práticas: `dart format .` e `dart analyze`.
4. Envie suas alterações via Pull Request.

---

## 📄 Licença

Este projeto está sob a licença **MIT**.
