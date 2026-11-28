import 'dart:io';
import 'package:dart_quiz_universe/models/jogador.dart';
import 'package:dart_quiz_universe/models/ranking.dart';
import 'package:dart_quiz_universe/utils/persistence.dart';
import 'package:dart_quiz_universe/utils/ansi_colors.dart';

class RankingService {
  static const String _filePath = 'ranking.json';

  /// Loads the ranking list from JSON. Returns empty list if file missing.
  static List<RankingEntry> loadRanking() {
    final data = JsonPersistence.readJson(_filePath);
    if (data is List) {
      return data
          .whereType<Map<String, dynamic>>()
          .map((json) => RankingEntry.fromJson(json))
          .toList();
    }
    return [];
  }

  /// Saves the ranking list to JSON.
  static void saveRanking(List<RankingEntry> ranking) {
    JsonPersistence.writeJson(_filePath, ranking.map((e) => e.toJson()).toList());
  }

  /// Adds a new entry or updates existing one for the given player.
  static void addOrUpdatePlayer(Jogador jogador) {
    final ranking = loadRanking();
    final existing = ranking.indexWhere((e) => e.nome == jogador.nome);
    final entry = RankingEntry(
      nome: jogador.nome,
      pontuacao: jogador.pontuacao,
      xp: jogador.xp,
      moedas: jogador.moedas,
    );
    if (existing >= 0) {
      ranking[existing] = entry;
    } else {
      ranking.add(entry);
    }
    // Ordenar decrescente por pontuação
    ranking.sort((a, b) => b.pontuacao.compareTo(a.pontuacao));
    saveRanking(ranking);
  }

  /// Exibe o ranking geral no terminal formatado com cores.
  static void exibirRanking() {
    final ranking = loadRanking();
    stdout.writeln('\n' + AnsiColors.bold + '=== RANKING GERAL ===' + AnsiColors.reset);
    if (ranking.isEmpty) {
      stdout.writeln('Nenhum jogador registrado no ranking ainda.');
    } else {
      for (var i = 0; i < ranking.length; i++) {
        final r = ranking[i];
        stdout.writeln('${i + 1}º - ${r.nome} | Pontos: ${r.pontuacao} | XP: ${r.xp} | Moedas: ${r.moedas}');
      }
    }
    stdout.writeln('=====================\n');
  }
}

