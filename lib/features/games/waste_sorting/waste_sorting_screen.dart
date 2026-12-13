import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/age_group.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/services/sound_service.dart';
import '../../../shared/widgets/game_scaffold.dart';
import '../game_result.dart';
import 'waste_sorting_game.dart';

const _gameId = 'waste_sorting';

/// Chiqindi saralash: drag & drop orqali chiqindini to'g'ri qutiga solish.
class WasteSortingScreen extends ConsumerStatefulWidget {
  const WasteSortingScreen({super.key});

  @override
  ConsumerState<WasteSortingScreen> createState() => _WasteSortingScreenState();
}

class _WasteSortingScreenState extends ConsumerState<WasteSortingScreen> {
  final _game = WasteSortingGame();
  final _stopwatch = Stopwatch()..start();
  Timer? _timer;
  bool _showTryAgain = false;
  bool _celebrating = false;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _onDrop(WasteItem item, int binIndex) {
    final outcome = _game.drop(item, binIndex);
    final sound = ref.read(soundServiceProvider);
    _timer?.cancel();
    setState(() => _showTryAgain = outcome == WasteDropOutcome.wrong);

    switch (outcome) {
      case WasteDropOutcome.correct:
        sound.play(SoundService.correct);
      case WasteDropOutcome.wrong:
        // Chiqindi o'z joyiga qaytadi, jazo yo'q — faqat rag'batlantirish.
        sound.play(SoundService.tryAgain);
        _timer = Timer(const Duration(milliseconds: 1200), () {
          if (mounted) setState(() => _showTryAgain = false);
        });
      case WasteDropOutcome.roundFinished:
        sound.play(SoundService.correct);
        setState(() => _celebrating = true);
        _timer = Timer(const Duration(milliseconds: 1200), () {
          if (!mounted) return;
          setState(() {
            _celebrating = false;
            _game.startNextRound();
          });
        });
      case WasteDropOutcome.gameFinished:
        _stopwatch.stop();
        sound.play(SoundService.win);
        setState(() => _celebrating = true);
        _timer = Timer(const Duration(milliseconds: 1000), () {
          if (!mounted) return;
          finishGame(
            context,
            ref,
            GameResult(gameId: _gameId, stars: _game.stars, duration: _stopwatch.elapsed),
          );
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    final round = _game.currentRound;

    return GameScaffold(
      title: AppStrings.wasteSortingTitle,
      color: AgeGroup.a.color,
      trailing: Text(
        AppStrings.round(_game.roundIndex + 1, _game.rounds.length),
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              _celebrating ? AppStrings.wellDone : AppStrings.wasteSortingHint,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            SizedBox(
              height: 36,
              child: _showTryAgain
                  ? Text(
                      AppStrings.tryAgain,
                      style: TextStyle(fontSize: 22, color: Color(0xFFFB8C00)),
                    )
                  : null,
            ),
            // Saralanadigan chiqindilar
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 20,
                    runSpacing: 20,
                    children: [
                      for (final item in _game.remaining)
                        Draggable<WasteItem>(
                          data: item,
                          feedback: _ItemView(item: item, size: 96),
                          childWhenDragging: Opacity(
                            opacity: 0.25,
                            child: _ItemView(item: item, size: 80),
                          ),
                          child: _ItemView(item: item, size: 80),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            // Qutilar
            Row(
              children: [
                for (var i = 0; i < round.bins.length; i++)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: _BinView(
                        kind: round.bins[i],
                        placed: _game.placed[i],
                        onAccept: (item) => _onDrop(item, i),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Bitta chiqindi — oq doira ichida emoji.
class _ItemView extends StatelessWidget {
  const _ItemView({required this.item, required this.size});

  final WasteItem item;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))],
        ),
        child: Text(item.emoji, style: TextStyle(fontSize: size * 0.55)),
      ),
    );
  }
}

String _binLabel(WasteKind kind) => switch (kind) {
      WasteKind.paper => AppStrings.wastePaper,
      WasteKind.plastic => AppStrings.wastePlastic,
      WasteKind.glass => AppStrings.wasteGlass,
      WasteKind.organic => AppStrings.wasteOrganic,
    };

class _BinView extends StatelessWidget {
  const _BinView({required this.kind, required this.placed, required this.onAccept});

  final WasteKind kind;
  final List<WasteItem> placed;
  final ValueChanged<WasteItem> onAccept;

  @override
  Widget build(BuildContext context) {
    return DragTarget<WasteItem>(
      onWillAcceptWithDetails: (_) => true,
      onAcceptWithDetails: (details) => onAccept(details.data),
      builder: (context, candidates, rejected) {
        final hovering = candidates.isNotEmpty;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          height: 170,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: kind.color.withValues(alpha: hovering ? 0.55 : 0.3),
            borderRadius: BorderRadius.circular(AppSizes.radius),
            border: Border.all(
              color: hovering ? AppColors.text : kind.color,
              width: hovering ? 5 : 3,
            ),
          ),
          child: Column(
            children: [
              // Quti belgisi: shu turdagi birinchi chiqindi + nomi.
              Text(kind.emojis.first, style: const TextStyle(fontSize: 40)),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  _binLabel(kind),
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const Spacer(),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 2,
                runSpacing: 2,
                children: [
                  for (final item in placed)
                    Text(item.emoji, style: const TextStyle(fontSize: 20)),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
