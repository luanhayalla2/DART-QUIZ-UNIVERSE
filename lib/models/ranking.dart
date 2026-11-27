class RankingEntry {
  final String nome;
  final int pontuacao;
  final int xp;
  final int moedas;

  RankingEntry({
    required this.nome,
    required this.pontuacao,
    required this.xp,
    required this.moedas,
  });

  Map<String, dynamic> toJson() => {
        'nome': nome,
        'pontuacao': pontuacao,
        'xp': xp,
        'moedas': moedas,
      };

  factory RankingEntry.fromJson(Map<String, dynamic> json) => RankingEntry(
        nome: json['nome'] as String,
        pontuacao: json['pontuacao'] as int,
        xp: json['xp'] as int,
        moedas: json['moedas'] as int,
      );
}
