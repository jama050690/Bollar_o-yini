import 'dart:math';

import '../../../core/storage/hive_storage.dart';
import '../game_result.dart';
import 'travel_data.dart';

class TravelQuiz {
  const TravelQuiz(this.text, this.answer, this.options);

  final String text;
  final String answer;
  final List<String> options;
}

enum TravelOutcome { correct, wrong, finished }

/// Bitta shahar bo'yicha kviz.
/// Oson rejim (8–9 yosh): 3 savol, 3 variant. Qiyin rejim (10–12 yosh): 5 savol, 4 variant.
class TravelGame {
  TravelGame(this.city, {required this.hard, Random? random}) {
    final rnd = random ?? Random();
    final source = hard ? city.questions : city.questions.take(easyQuestionCount);
    questions = [
      for (final q in source)
        TravelQuiz(
          q.text,
          q.answer,
          [q.answer, ...q.wrong.take(hard ? 3 : 2)]..shuffle(rnd),
        ),
    ]..shuffle(rnd);
  }

  static const easyQuestionCount = 3;

  final TravelCity city;
  final bool hard;
  late final List<TravelQuiz> questions;
  int step = 0;
  int mistakes = 0;

  TravelQuiz get current => questions[step];
  bool get isFinished => step == questions.length;
  int get stars => starsForMistakes(mistakes);

  TravelOutcome answer(String option) {
    if (option != current.answer) {
      mistakes++;
      return TravelOutcome.wrong;
    }
    step++;
    return isFinished ? TravelOutcome.finished : TravelOutcome.correct;
  }
}

/// Pasport muhrlari: profil borib kelgan shaharlar (faqat qurilmada saqlanadi).
abstract final class TravelStamps {
  static String _key(String profileId) => 'travelStamps|$profileId';

  static Set<String> load(String? profileId) {
    if (profileId == null) return {};
    final saved = HiveStorage.settings.get(_key(profileId)) as List? ?? const [];
    return saved.cast<String>().toSet();
  }

  static void add(String? profileId, String cityId) {
    if (profileId == null) return;
    final stamps = load(profileId)..add(cityId);
    HiveStorage.settings.put(_key(profileId), stamps.toList());
  }
}
