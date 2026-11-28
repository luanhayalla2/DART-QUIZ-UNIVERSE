import 'dart:io';
import 'package:dart_quiz_universe/models/jogador.dart';
import 'package:dart_quiz_universe/models/pergunta.dart';
import 'package:dart_quiz_universe/models/modo_jogo.dart';
import 'package:dart_quiz_universe/data/banco_perguntas.dart';
import 'package:dart_quiz_universe/services/quiz_service.dart';
import 'package:dart_quiz_universe/utils/validacao.dart';
import 'package:dart_quiz_universe/utils/ansi_colors.dart';
import 'package:dart_quiz_universe/services/ranking_service.dart';

void main() {
  stdout.writeln(AnsiColors.bold + '=== DART QUIZ UNIVERSE ===' + AnsiColors.reset);
  stdout.write('Digite seu nome: ');
  String? nome = stdin.readLineSync();
  while (nome == null || nome.trim().isEmpty) {
    stdout.write('Nome nao pode ser vazio. Digite novamente: ');
    nome = stdin.readLineSync();
  }

  final jogador = Jogador(nome.trim());

  // Loop principal do jogo: permite continuar e escolher outro modo de jogo
  while (true) {
    // ---- selecao de modo ----
    stdout.writeln('\nEscolha o modo de jogo:');
    stdout.writeln('0 - Sair');
    stdout.writeln('1 - Classico (todas as perguntas)');
    stdout.writeln('2 - Sobrevivencia');
    stdout.writeln('3 - Desafio');
    stdout.writeln('4 - Aleatorio');
    stdout.writeln('5 - Duelo');
    stdout.writeln('6 - Extra (placeholder)');
    stdout.writeln('7 - Ver Ranking');
    stdout.write('Opcao: ');
    String? modoStr = stdin.readLineSync();

    // Validacao: aceita apenas numeros de 0 a 7.
    while (true) {
      if (modoStr != null && ['0', '1', '2', '3', '4', '5', '6', '7'].contains(modoStr.trim())) {
        modoStr = modoStr.trim();
        break;
      }
      stdout.writeln(AnsiColors.error('Entrada invalida. Apenas numeros de 0 a 7 sao opcoes validas.'));
      stdout.write('Opcao: ');
      modoStr = stdin.readLineSync();
    }

    // Apos validacao, verifica se o usuario quer sair.
    if (modoStr == '0') {
      stdout.writeln('Saindo do jogo... Ate logo!');
      exit(0);
    }

    // Opcao para visualizar o ranking
    if (modoStr == '7') {
      RankingService.exibirRanking();
      stdout.write('Pressione Enter para voltar ao menu...');
      stdin.readLineSync();
      continue;
    }

    final modo = ModoJogo.values[int.parse(modoStr) - 1];

    // Carrega perguntas de acordo com o modo
    final List<Pergunta> perguntas;
    switch (modo) {
      case ModoJogo.classico:
        perguntas = BancoPerguntas.perguntasGeral;
        break;
      default:
        stdout.writeln(AnsiColors.warning('Modo ainda nao implementado - usando modo classico como fallback.'));
        perguntas = BancoPerguntas.perguntasGeral;
    }

    int acertos = 0;
    for (var i = 0; i < perguntas.length; i++) {
      final p = perguntas[i];
      stdout.writeln('\nPergunta ${i + 1}: ${p.enunciado}');
      for (var alt in p.alternativas) {
        stdout.writeln(alt);
      }

      String? resp;
      while (true) {
        stdout.write('Sua resposta (A-D): ');
        resp = stdin.readLineSync()?.toUpperCase().trim();
        if (Validacao.respostaValida(resp)) {
          break;
        }
        stdout.writeln(AnsiColors.error('Entrada invalida! Apenas letras (A, B, C ou D) sao opcoes validas. Numeros e simbolos nao sao aceitos.'));
      }

      bool correta = QuizService.verificarResposta(p, resp!);
      if (correta) {
        stdout.writeln(AnsiColors.success('Correto!'));
        acertos++;
        jogador.adicionarPonto(QuizService.pontosPorDificuldade(p.dificuldade));
      } else {
        stdout.writeln(AnsiColors.error('Errado. A resposta correta era ${p.correta}.'));
      }
    }

    double perc = acertos / perguntas.length * 100;
    final classificacao = QuizService.classificarDesempenho(perc);

    stdout.writeln('\n--- Resultado ---');
    stdout.writeln('Jogador: ${jogador.nome}');
    stdout.writeln('Acertos: $acertos de ${perguntas.length}');
    stdout.writeln('Pontuacao: ${jogador.pontuacao}');
    stdout.writeln('Desempenho: $classificacao (${perc.toStringAsFixed(1)}%)');

    // Salvar/atualizar ranking
    RankingService.addOrUpdatePlayer(jogador);

    // Opcao para continuar ou voltar para a escolha do modo de jogo
    stdout.writeln('\n--- O que deseja fazer? ---');
    stdout.writeln('1 - Continuar (Escolher outro modo de jogo)');
    stdout.writeln('0 - Sair');
    stdout.write('Opcao: ');
    String? escolhaFinal = stdin.readLineSync()?.trim();

    while (escolhaFinal != '1' && escolhaFinal != '0') {
      stdout.writeln(AnsiColors.error('Opcao invalida. Digite 1 para continuar ou 0 para sair.'));
      stdout.write('Opcao: ');
      escolhaFinal = stdin.readLineSync()?.trim();
    }

    if (escolhaFinal == '0') {
      stdout.writeln('Obrigado por jogar! Ate logo!');
      break;
    }

    // Se escolheu 1, o while reinicia e volta para 'Escolha o modo de jogo'
  }
}
