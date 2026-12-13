import 'package:flutter/widgets.dart';

import '../../core/constants/age_group.dart';
import '../../core/constants/app_strings.dart';
import 'alphabets/alphabets_screen.dart';
import 'anagram/anagram_screen.dart';
import 'arithmetic/arithmetic_screen.dart';
import 'block_coding/block_coding_screen.dart';
import 'clock/clock_screen.dart';
import 'coloring/coloring_screen.dart';
import 'counting/counting_screen.dart';
import 'crossword/crossword_screen.dart';
import 'equations/equations_screen.dart';
import 'fractions/fractions_screen.dart';
import 'geo_quiz/geo_quiz_screen.dart';
import 'geometry/geometry_screen.dart';
import 'letter_number/letter_number_screen.dart';
import 'match_pairs/match_pairs_screen.dart';
import 'math_adventure/math_adventure_screen.dart';
import 'maze_quiz/maze_quiz_screen.dart';
import 'memory_match/memory_match_screen.dart';
import 'mini_sudoku/mini_sudoku_screen.dart';
import 'nature_quiz/nature_quiz_screen.dart';
import 'patterns/patterns_screen.dart';
import 'percent/percent_screen.dart';
import 'sequence/sequence_screen.dart';
import 'shape_builder/shape_builder_screen.dart';
import 'shape_sorter/shape_sorter_screen.dart';
import 'shop/shop_screen.dart';
import 'speed_math/speed_math_screen.dart';
import 'sudoku/sudoku_screen.dart';
import 'times_table/times_table_screen.dart';
import 'translate/translate_screen.dart';
import 'translate_plus/translate_plus_screen.dart';
import 'travel/travel_screen.dart';
import 'waste_sorting/waste_sorting_screen.dart';
import 'word_builder/word_builder_screen.dart';

/// Bitta mini-o'yin haqida ma'lumot. Har bir o'yin mustaqil papkada (FR-3).
class GameInfo {
  const GameInfo({
    required this.id,
    required this.title,
    required this.emoji,
    required this.group,
    required this.builder,
  });

  final String id;
  final String title;
  final String emoji;
  final AgeGroup group;
  final Widget Function() builder;
}

/// Getter: o'yin nomlari har safar joriy tilda olinadi.
List<GameInfo> get gameCatalog => [
  GameInfo(
    id: 'memory_match',
    title: AppStrings.memoryTitle,
    emoji: '🃏',
    group: AgeGroup.a,
    builder: () => const MemoryMatchScreen(),
  ),
  GameInfo(
    id: 'letter_number',
    title: AppStrings.letterNumberTitle,
    emoji: '🔤',
    group: AgeGroup.a,
    builder: () => const LetterNumberScreen(),
  ),
  GameInfo(
    id: 'shape_sorter',
    title: AppStrings.shapeSorterTitle,
    emoji: '🔺',
    group: AgeGroup.a,
    builder: () => const ShapeSorterScreen(),
  ),
  GameInfo(
    id: 'times_table',
    title: AppStrings.timesTableTitle,
    emoji: '✖️',
    group: AgeGroup.a,
    builder: () => const TimesTableScreen(),
  ),
  GameInfo(
    id: 'alphabets',
    title: AppStrings.alphabetsTitle,
    emoji: '🌍',
    group: AgeGroup.a,
    builder: () => const AlphabetsScreen(),
  ),
  GameInfo(
    id: 'counting',
    title: AppStrings.countingTitle,
    emoji: '💯',
    group: AgeGroup.a,
    builder: () => const CountingScreen(),
  ),
  GameInfo(
    id: 'shape_builder',
    title: AppStrings.shapeBuilderTitle,
    emoji: '🏠',
    group: AgeGroup.a,
    builder: () => const ShapeBuilderScreen(),
  ),
  GameInfo(
    id: 'coloring',
    title: AppStrings.coloringTitle,
    emoji: '🎨',
    group: AgeGroup.a,
    builder: () => const ColoringScreen(),
  ),
  GameInfo(
    id: 'match_pairs',
    title: AppStrings.matchPairsTitle,
    emoji: '🐾',
    group: AgeGroup.a,
    builder: () => const MatchPairsScreen(),
  ),
  GameInfo(
    id: 'patterns',
    title: AppStrings.patternsTitle,
    emoji: '🔁',
    group: AgeGroup.a,
    builder: () => const PatternsScreen(),
  ),
  GameInfo(
    id: 'waste_sorting',
    title: AppStrings.wasteSortingTitle,
    emoji: '♻️',
    group: AgeGroup.a,
    builder: () => const WasteSortingScreen(),
  ),
  // ---------- Modul B (8–9 yosh) ----------
  GameInfo(
    id: 'math_adventure',
    title: AppStrings.mathTitle,
    emoji: '🚀',
    group: AgeGroup.b,
    builder: () => const MathAdventureScreen(),
  ),
  GameInfo(
    id: 'word_builder',
    title: AppStrings.wordBuilderTitle,
    emoji: '🔠',
    group: AgeGroup.b,
    builder: () => const WordBuilderScreen(),
  ),
  GameInfo(
    id: 'maze_quiz',
    title: AppStrings.mazeQuizTitle,
    emoji: '🧭',
    group: AgeGroup.b,
    builder: () => const MazeQuizScreen(),
  ),
  GameInfo(
    id: 'mini_sudoku',
    title: AppStrings.sudokuTitle,
    emoji: '🔢',
    group: AgeGroup.b,
    builder: () => const MiniSudokuScreen(),
  ),
  GameInfo(
    id: 'crossword',
    title: AppStrings.crosswordTitle,
    emoji: '🧩',
    group: AgeGroup.b,
    builder: () => const CrosswordScreen(),
  ),
  GameInfo(
    id: 'arithmetic',
    title: AppStrings.arithmeticTitle,
    emoji: '➗',
    group: AgeGroup.b,
    builder: () => const ArithmeticScreen(),
  ),
  GameInfo(
    id: 'translate',
    title: AppStrings.translateTitle,
    emoji: '🌐',
    group: AgeGroup.b,
    builder: () => const TranslateScreen(),
  ),
  GameInfo(
    id: 'clock',
    title: AppStrings.clockTitle,
    emoji: '⏰',
    group: AgeGroup.b,
    builder: () => const ClockScreen(),
  ),
  GameInfo(
    id: 'shop',
    title: AppStrings.shopTitle,
    emoji: '💰',
    group: AgeGroup.b,
    builder: () => const ShopScreen(),
  ),
  GameInfo(
    id: 'fractions',
    title: AppStrings.fractionsTitle,
    emoji: '🍕',
    group: AgeGroup.b,
    builder: () => const FractionsScreen(),
  ),
  GameInfo(
    id: 'travel',
    title: AppStrings.travelTitle,
    emoji: '🧳',
    group: AgeGroup.b,
    builder: () => const TravelScreen(gameId: 'travel', hard: false),
  ),
  GameInfo(
    id: 'equations',
    title: AppStrings.equationsTitle,
    emoji: '✖️',
    group: AgeGroup.c,
    builder: () => const EquationsScreen(),
  ),
  GameInfo(
    id: 'sequence',
    title: AppStrings.sequenceTitle,
    emoji: '🔢',
    group: AgeGroup.c,
    builder: () => const SequenceScreen(),
  ),
  GameInfo(
    id: 'geometry',
    title: AppStrings.geometryTitle,
    emoji: '📐',
    group: AgeGroup.c,
    builder: () => const GeometryScreen(),
  ),
  GameInfo(
    id: 'percent',
    title: AppStrings.percentTitle,
    emoji: '💯',
    group: AgeGroup.c,
    builder: () => const PercentScreen(),
  ),
  GameInfo(
    id: 'geo_quiz',
    title: AppStrings.geoTitle,
    emoji: '🌍',
    group: AgeGroup.c,
    builder: () => const GeoQuizScreen(),
  ),
  GameInfo(
    id: 'nature_quiz',
    title: AppStrings.natureTitle,
    emoji: '🌿',
    group: AgeGroup.c,
    builder: () => const NatureQuizScreen(),
  ),
  GameInfo(
    id: 'anagram',
    title: AppStrings.anagramTitle,
    emoji: '🔤',
    group: AgeGroup.c,
    builder: () => const AnagramScreen(),
  ),
  GameInfo(
    id: 'translate_plus',
    title: AppStrings.translatePlusTitle,
    emoji: '🗣️',
    group: AgeGroup.c,
    builder: () => const TranslatePlusScreen(),
  ),
  GameInfo(
    id: 'speed_math',
    title: AppStrings.speedMathTitle,
    emoji: '⚡',
    group: AgeGroup.c,
    builder: () => const SpeedMathScreen(),
  ),
  GameInfo(
    id: 'sudoku',
    title: AppStrings.sudokuBigTitle,
    emoji: '🧩',
    group: AgeGroup.c,
    builder: () => const SudokuScreen(),
  ),
  GameInfo(
    id: 'block_coding',
    title: AppStrings.codingTitle,
    emoji: '🤖',
    group: AgeGroup.c,
    builder: () => const BlockCodingScreen(),
  ),
  GameInfo(
    id: 'travel_plus',
    title: AppStrings.travelPlusTitle,
    emoji: '✈️',
    group: AgeGroup.c,
    builder: () => const TravelScreen(gameId: 'travel_plus', hard: true),
  ),
];

GameInfo? gameById(String id) {
  for (final game in gameCatalog) {
    if (game.id == id) return game;
  }
  return null;
}

List<GameInfo> gamesFor(AgeGroup group) =>
    gameCatalog.where((game) => game.group == group).toList();
