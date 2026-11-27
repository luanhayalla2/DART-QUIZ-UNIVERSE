class Jogador {
  final String nome;
  int pontuacao = 0;
  int xp = 0;
  int moedas = 0;

  Jogador(this.nome);

  void adicionarPonto(int pontos) {
    pontuacao += pontos;
    xp += pontos; // exemplo simples: XP = pontos
    moedas += (pontos ~/ 10); // 1 moeda a cada 10 pontos
  }
}
