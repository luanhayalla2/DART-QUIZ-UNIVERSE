enum Dificuldade { facil, media, dificil, especialista }


class Pergunta {
  final String enunciado;
  final List<String> alternativas; // A, B, C, D
  final String correta; // "A", "B", "C", "D"
  final Dificuldade dificuldade;

  Pergunta({
    required this.enunciado,
    required this.alternativas,
    required this.correta,
    required this.dificuldade,
  });
}
