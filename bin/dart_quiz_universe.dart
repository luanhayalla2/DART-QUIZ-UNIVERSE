import 'dart:io';
import 'package:dart_quiz_universe/models/jogador.dart';
import 'package:dart_quiz_universe/models/pergunta.dart';
import 'package:dart_quiz_universe/models/modo_jogo.dart';
import 'package:dart_quiz_universe/data/banco_perguntas.dart';
import 'package:dart_quiz_universe/services/quiz_service.dart';
import 'package:dart_quiz_universe/utils/validacao.dart';
import 'package:dart_quiz_universe/utils/ansi_colors.dart';
import 'package:dart_quiz_universe/services/ranking_service.dart';
import 'package:dart_quiz_universe/services/ranking_service.dart';

void main() {
  stdout.writeln(AnsiColors.bold + '=== DART QUIZ UNIVERSE ===' + AnsiColors.reset);
  stdout.write('Digite seu nome: ');
  String? nome = stdin.readLineSync();
  while (nome == null || nome.trim().isEmpty) {
    stdout.write('Nome não pode ser vazio. Digite novamente: ');
    nome = stdin.readLineSync();
  }
  final jogador = Jogador(nome.trim());

  // ---- seleção de modo ----
  stdout.writeln('\nEscolha o modo de jogo:');
  stdout.writeln('1 - Clássico (todas as perguntas)');
  stdout.writeln('2 - Sobrevivência');
  stdout.writeln('3 - Desafio');
  stdout.writeln('4 - Aleatório');
  stdout.writeln('5 - Duelo');
  stdout.write('Opção: ');
  String? modoStr = stdin.readLineSync();
  while (!['1','2','3','4','5'].contains(modoStr)) {
    stdout.write('Opção inválida. Digite entre 1 e 5: ');
    modoStr = stdin.readLineSync();
  }
  final modo = ModoJogo.values[int.parse(modoStr!) - 1];

  // Carrega perguntas de acordo com o modo (por enquanto apenas clássico usa todas as perguntas)
  final List<Pergunta> perguntas;
  switch (modo) {
    case ModoJogo.clássico:
      perguntas = BancoPerguntas.perguntasGeral;
      break;
    // Outros modos ainda são placeholders – reutilizamos as perguntas padrão
    default:
      stdout.writeln(AnsiColors.warning('Modo ainda não implementado – usando modo clássico como fallback.'));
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
    do {
      stdout.write('Sua resposta (A‑D): ');
      resp = stdin.readLineSync()?.toUpperCase();
    } while (!Validacao.respostaValida(resp));
    bool correta = QuizService.verificarResposta(p, resp!);
    if (correta) {
      stdout.writeln(AnsiColors.success('✅ Correto!'));
      acertos++;
      jogador.adicionarPonto(QuizService.pontosPorDificuldade(p.dificuldade));
    } else {
      stdout.writeln(AnsiColors.error('❌ Errado. A resposta correta era ${p.correta}.'));
    }
  }

  double perc = acertos / perguntas.length * 100;
  final classificacao = QuizService.classificarDesempenho(perc);
  stdout.writeln('\n--- Resultado ---');
  stdout.writeln('Jogador: ${jogador.nome}');
  stdout.writeln('Acertos: $acertos de ${perguntas.length}');
  stdout.writeln('Pontuação: ${jogador.pontuacao}');
  stdout.writeln('Desempenho: $classificacao (${perc.toStringAsFixed(1)}%)');
  // Salvar/atualizar ranking
  RankingService.addOrUpdatePlayer(jogador);
}
