import 'dart:math';
import 'dart:ui';

import '../game_result.dart';

/// Chiqindi turi — har biri o'z qutisiga ega.
enum WasteKind {
  paper(Color(0xFF42A5F5), ['📰', '📦', '✉️', '📄']),
  plastic(Color(0xFFFFCA28), ['🧴', '🥤', '🛍️']),
  glass(Color(0xFF66BB6A), ['🥛', '🍯', '🪞']),
  organic(Color(0xFF8D6E63), ['🍌', '🍎', '🥕', '🍂', '🍉']);

  const WasteKind(this.color, this.emojis);

  final Color color;

  /// Shu turdagi chiqindilar.
  final List<String> emojis;
}

class WasteItem {
  const WasteItem(this.id, this.emoji, this.kind);

  final int id;
  final String emoji;
  final WasteKind kind;
}

class WasteRound {
  WasteRound(this.bins, this.items);

  final List<WasteKind> bins;
  final List<WasteItem> items;
}

enum WasteDropOutcome { correct, wrong, roundFinished, gameFinished }

/// O'yin mantiqi. Raundlar: 2 quti → 3 quti → 4 quti (osondan qiyinga).
class WasteSortingGame {
  WasteSortingGame({Random? random}) : rounds = _buildRounds(random ?? Random()) {
    _resetRound();
  }

  static const itemsPerBin = 2;

  final List<WasteRound> rounds;
  int roundIndex = 0;
  int mistakes = 0;

  /// Hali saralanmagan chiqindilar.
  late List<WasteItem> remaining;

  /// Har bir qutiga (indeks bo'yicha) tushgan chiqindilar.
  late List<List<WasteItem>> placed;

  WasteRound get currentRound => rounds[roundIndex];
  int get stars => starsForMistakes(mistakes);

  static List<WasteRound> _buildRounds(Random random) {
    var nextId = 0;

    WasteRound round(List<WasteKind> kinds) {
      final items = [
        for (final kind in kinds)
          for (final emoji in (List.of(kind.emojis)..shuffle(random)).take(itemsPerBin))
            WasteItem(nextId++, emoji, kind),
      ]..shuffle(random);
      return WasteRound(kinds, items);
    }

    final shuffled = List.of(WasteKind.values)..shuffle(random);
    return [
      round(shuffled.take(2).toList()),
      round(shuffled.take(3).toList()),
      round(WasteKind.values),
    ];
  }

  void _resetRound() {
    remaining = List.of(currentRound.items);
    placed = [for (final _ in currentRound.bins) <WasteItem>[]];
  }

  WasteDropOutcome drop(WasteItem item, int binIndex) {
    if (currentRound.bins[binIndex] != item.kind) {
      mistakes++;
      return WasteDropOutcome.wrong;
    }
    remaining.removeWhere((i) => i.id == item.id);
    placed[binIndex].add(item);
    if (remaining.isNotEmpty) return WasteDropOutcome.correct;
    return roundIndex == rounds.length - 1
        ? WasteDropOutcome.gameFinished
        : WasteDropOutcome.roundFinished;
  }

  void startNextRound() {
    roundIndex++;
    _resetRound();
  }
}
