// Placeholder implementation for Sobrevivência mode
// Future: implement limited lives, stop on first wrong answer.
import 'package:dart_quiz_universe/models/pergunta.dart';
import 'package:dart_quiz_universe/models/jogador.dart';
import 'package:dart_quiz_universe/services/quiz_service.dart';
import 'package:dart_quiz_universe/utils/validacao.dart';
import 'dart:io';
import 'package:dart_quiz_universe/utils/ansi_colors.dart';

class SurvivalMode {
  final List<Pergunta> perguntas;
  final Jogador jogador;

  SurvivalMode({required this.perguntas, required this.jogador});

  void play() {
    stdout.writeln(AnsiColors.info('Modo Sobrevivência ainda em desenvolvimento.'));
    // Placeholder: behave like classic mode for now.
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
        stdout.writeln(AnsiColors.error('❌ Errado.'));
        break; // In real survival, game ends on first error.
      }
    }
    stdout.writeln('Acertos no modo Sobrevivência: $acertos');
  }
}
