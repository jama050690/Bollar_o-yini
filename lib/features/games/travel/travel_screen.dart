import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/age_group.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/services/sound_service.dart';
import '../../../shared/widgets/choice_card.dart';
import '../../../shared/widgets/game_scaffold.dart';
import '../../profile/profile_providers.dart';
import '../game_result.dart';
import 'travel_data.dart';
import 'travel_game.dart';

enum _Phase { map, journey, facts, quiz }

/// Sayohat: bola shaharni tanlaydi, poyezd/samolyotda boradi,
/// shahar haqida bilib oladi, savollarga javob beradi va pasportga muhr oladi.
/// [hard] = false — Modul B (8–9 yosh), true — Modul C (10–12 yosh).
class TravelScreen extends ConsumerStatefulWidget {
  const TravelScreen({super.key, required this.gameId, required this.hard});

  final String gameId;
  final bool hard;

  @override
  ConsumerState<TravelScreen> createState() => _TravelScreenState();
}

class _TravelScreenState extends ConsumerState<TravelScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _journey = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  )..addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        setState(() => _phase = _Phase.facts);
      }
    });

  final _stopwatch = Stopwatch();
  Timer? _timer;
  _Phase _phase = _Phase.map;
  TravelRegion _region = TravelRegion.uzbekistan;
  TravelGame? _game;
  String? _wrong;

  /// To'g'ri topilgan savol qisqa vaqt yashil holda ko'rsatiladi.
  TravelQuiz? _solved;

  String get _title => widget.hard ? AppStrings.travelPlusTitle : AppStrings.travelTitle;
  Color get _color => widget.hard ? AgeGroup.c.color : AgeGroup.b.color;

  @override
  void dispose() {
    _timer?.cancel();
    _journey.dispose();
    super.dispose();
  }

  void _travelTo(TravelCity city) {
    setState(() {
      _game = TravelGame(city, hard: widget.hard);
      _phase = _Phase.journey;
    });
    _journey.forward(from: 0);
  }

  void _startQuiz() {
    setState(() => _phase = _Phase.quiz);
    _stopwatch
      ..reset()
      ..start();
  }

  void _onAnswer(String option) {
    final game = _game!;
    if (_solved != null || game.isFinished) return;

    final question = game.current;
    final outcome = game.answer(option);
    final sound = ref.read(soundServiceProvider);
    _timer?.cancel();

    switch (outcome) {
      case TravelOutcome.wrong:
        sound.play(SoundService.tryAgain);
        setState(() => _wrong = option);
        _timer = Timer(const Duration(milliseconds: 900), () {
          if (mounted) setState(() => _wrong = null);
        });
      case TravelOutcome.correct:
        sound.play(SoundService.correct);
        setState(() {
          _wrong = null;
          _solved = question;
        });
        _timer = Timer(const Duration(milliseconds: 900), () {
          if (mounted) setState(() => _solved = null);
        });
      case TravelOutcome.finished:
        _stopwatch.stop();
        sound.play(SoundService.win);
        TravelStamps.add(ref.read(activeProfileProvider)?.id, game.city.id);
        setState(() {
          _wrong = null;
          _solved = question;
        });
        _timer = Timer(const Duration(milliseconds: 1400), () {
          if (!mounted) return;
          finishGame(
            context,
            ref,
            GameResult(gameId: widget.gameId, stars: game.stars, duration: _stopwatch.elapsed),
          );
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    final game = _game;
    return GameScaffold(
      title: _title,
      color: _color,
      trailing: _phase == _Phase.quiz && game != null
          ? Text(
              AppStrings.round(
                (game.step + (_solved == null ? 1 : 0)).clamp(1, game.questions.length),
                game.questions.length,
              ),
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            )
          : null,
      child: switch (_phase) {
        _Phase.map => _buildMap(),
        _Phase.journey => _buildJourney(game!.city),
        _Phase.facts => _buildFacts(game!.city),
        _Phase.quiz => _buildQuiz(game!),
      },
    );
  }

  Widget _buildMap() {
    final stamps = TravelStamps.load(ref.watch(activeProfileProvider)?.id);
    final cities = citiesOf(_region);
    final visited = cities.where((c) => stamps.contains(c.id)).length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            for (final region in TravelRegion.values)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: _RegionTab(
                    region: region,
                    selected: region == _region,
                    color: _color,
                    onTap: () => setState(() => _region = region),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          AppStrings.travelChooseCity,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 4),
        Text(
          AppStrings.travelStamps(visited, cities.length),
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 20, color: AppColors.text),
        ),
        const SizedBox(height: 16),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 14,
          runSpacing: 14,
          children: [
            for (final city in cities)
              ChoiceCard(
                emoji: city.emoji,
                label: city.name,
                size: 140,
                color: stamps.contains(city.id) ? const Color(0xFFE8F5E9) : Colors.white,
                footer: stamps.contains(city.id)
                    ? const Text('🛂 ✅', style: TextStyle(fontSize: 20))
                    : null,
                onTap: () => _travelTo(city),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildJourney(TravelCity city) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            AppStrings.travelGoingTo(city.name),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 40),
          SizedBox(
            height: 120,
            child: AnimatedBuilder(
              animation: _journey,
              builder: (context, _) {
                final t = Curves.easeInOut.transform(_journey.value);
                return Stack(
                  children: [
                    // Yo'l chizig'i
                    const Align(
                      alignment: Alignment.bottomCenter,
                      child: Divider(thickness: 4, color: AppColors.text),
                    ),
                    Align(
                      alignment: const Alignment(1, 0),
                      child: Text(city.emoji, style: const TextStyle(fontSize: 56)),
                    ),
                    Align(
                      // Transport chapdan o'ngga, shahar oldigacha boradi.
                      alignment: Alignment(-1 + 1.6 * t, 0),
                      child: Text(city.region.vehicle, style: const TextStyle(fontSize: 64)),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFacts(TravelCity city) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Center(child: Text(city.emoji, style: const TextStyle(fontSize: 80))),
        Text(
          city.name,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppSizes.radius),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.travelDidYouKnow,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.text,
                ),
              ),
              for (final fact in city.facts)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    '⭐ $fact',
                    style: const TextStyle(fontSize: 20, color: AppColors.text),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        SizedBox(
          height: 72,
          child: FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: _color,
              foregroundColor: AppColors.text,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSizes.radius),
              ),
            ),
            onPressed: _startQuiz,
            child: Text(
              AppStrings.travelStartQuiz,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildQuiz(TravelGame game) {
    final q = _solved ?? game.current;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppSizes.radius),
          ),
          child: Column(
            children: [
              Text(game.city.emoji, style: const TextStyle(fontSize: 64)),
              const SizedBox(height: 8),
              Text(
                q.text,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.text,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 44,
          child: Center(
            child: _wrong != null
                ? Text(
                    AppStrings.tryAgain,
                    style: TextStyle(fontSize: 22, color: Color(0xFFFB8C00)),
                  )
                : null,
          ),
        ),
        for (final option in q.options)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Material(
              color: option == _wrong
                  ? const Color(0xFFFFE0B2)
                  : _solved != null && option == q.answer
                  ? const Color(0xFFC8E6C9)
                  : Colors.white,
              elevation: 3,
              borderRadius: BorderRadius.circular(AppSizes.radius),
              child: InkWell(
                borderRadius: BorderRadius.circular(AppSizes.radius),
                onTap: () => _onAnswer(option),
                child: SizedBox(
                  height: 72,
                  child: Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          option,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: AppColors.text,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Mintaqa tanlash tugmasi: "🇺🇿 O'zbekiston" / "🌍 Dunyo".
class _RegionTab extends StatelessWidget {
  const _RegionTab({
    required this.region,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  final TravelRegion region;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final label = switch (region) {
      TravelRegion.uzbekistan => AppStrings.levelUzbekistan,
      TravelRegion.world => AppStrings.levelWorld,
    };
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected ? color : Colors.white,
        elevation: selected ? 4 : 1,
        borderRadius: BorderRadius.circular(AppSizes.radius),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppSizes.radius),
          onTap: onTap,
          child: SizedBox(
            height: 72,
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    '${region.flag} $label',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.text,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
