import 'package:dart_quiz_universe/models/pergunta.dart';
import 'package:dart_quiz_universe/models/jogador.dart';

class QuizService {
  static bool verificarResposta(Pergunta pergunta, String resposta) {
    return pergunta.correta.toUpperCase() == resposta.toUpperCase();
  }

  static int pontosPorDificuldade(Dificuldade dif) {
    switch (dif) {
      case Dificuldade.facil:
        return 10;
      case Dificuldade.media:
        return 20;
      case Dificuldade.dificil:
        return 30;
      case Dificuldade.especialista:
        return 50;
    }
  }

  static String classificarDesempenho(double percent) {
    if (percent >= 100) return 'Lenda Suprema';
    if (percent >= 81) return 'Mestre';
    if (percent >= 61) return 'Especialista';
    if (percent >= 31) return 'Explorador';
    return 'Iniciante';
  }
}
