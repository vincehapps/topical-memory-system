import 'package:flutter/material.dart';

import '../data.dart';
import '../models.dart';
import '../progress.dart';
import '../theme.dart';
import '../widgets.dart';

class ScenarioPlayScreen extends StatefulWidget {
  const ScenarioPlayScreen({super.key, required this.scenarioId});

  final String scenarioId;

  @override
  State<ScenarioPlayScreen> createState() => _ScenarioPlayScreenState();
}

class _ScenarioPlayScreenState extends State<ScenarioPlayScreen> {
  int _step = 0;
  ScenarioOption? _picked;
  int _correct = 0;
  bool _done = false;

  Scenario get _scenario =>
      appData.scenarios.firstWhere((s) => s.id == widget.scenarioId);

  void _choose(ScenarioOption option) {
    if (_picked != null) return;
    setState(() {
      _picked = option;
      if (option.correct) _correct++;
    });
  }

  void _next() {
    final scenario = _scenario;
    if (_step + 1 >= scenario.steps.length) {
      appState.completeScenario(scenario.id);
      setState(() => _done = true);
    } else {
      setState(() {
        _step++;
        _picked = null;
      });
    }
  }

  void _restart() {
    setState(() {
      _step = 0;
      _picked = null;
      _correct = 0;
      _done = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final scenario = _scenario;
    return Scaffold(
      appBar: AppBar(title: Text(scenario.title)),
      body: _done
          ? _buildSummary(scenario)
          : _buildStep(context, scenario),
    );
  }

  Widget _buildSummary(Scenario scenario) {
    final total = scenario.steps.length;
    final bestVerses = [
      for (final step in scenario.steps)
        step.options.firstWhere((o) => o.correct).verse,
    ];
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 30),
      children: [
        const Icon(Icons.flag_rounded, size: 46, color: TmsColors.gold),
        const SizedBox(height: 10),
        Text(
          'Walkthrough complete',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 6),
        Text(
          'You picked the best verse in $_correct of $total steps.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 18),
        const SectionLabel('The best verses for this scenario'),
        const SizedBox(height: 8),
        for (final id in bestVerses) ...[
          Builder(builder: (context) {
            final v = appData.versesById[id]!;
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFFCF9F1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: TmsColors.line),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Pill(v.id),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          v.reference,
                          style: const TextStyle(
                            fontFamily: 'serif',
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: TmsColors.ink,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  VerseTextView(v, fontSize: 16),
                  const SizedBox(height: 8),
                  Text(
                    v.note,
                    style: const TextStyle(
                      fontSize: 13,
                      height: 1.45,
                      color: TmsColors.inkSoft,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
        const SizedBox(height: 8),
        FilledButton.icon(
          onPressed: _restart,
          icon: const Icon(Icons.refresh_rounded),
          label: const Text('Walk through it again'),
        ),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Back to scenarios'),
        ),
      ],
    );
  }

  Widget _buildStep(BuildContext context, Scenario scenario) {
    final step = scenario.steps[_step];
    final total = scenario.steps.length;
    final pickedVerse =
        _picked == null ? null : appData.versesById[_picked!.verse]!;
    final correctOpt = step.options.firstWhere((o) => o.correct);
    final correctVerse = appData.versesById[correctOpt.verse]!;

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 4, 18, 28),
      children: [
        Row(
          children: [
            Text(
              'Step ${_step + 1} of $total',
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: TmsColors.inkSoft,
              ),
            ),
            const Spacer(),
            Pill('Best picks $_correct', icon: Icons.auto_awesome_rounded),
          ],
        ),
        const SizedBox(height: 8),
        MasteryBar(value: (_step + 1) / total, height: 5),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: TmsColors.teal,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'THE SITUATION',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                  color: Color(0xFFF2C879),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                step.situation,
                style: const TextStyle(
                  fontFamily: 'serif',
                  fontSize: 17,
                  height: 1.5,
                  color: Color(0xFFF7F2E7),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Text(
          step.question,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: TmsColors.ink,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 10),
        for (final opt in step.options)
          _optionTile(opt, step),
        if (_picked != null && pickedVerse != null) ...[
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _picked!.correct
                  ? const Color(0xFFDCEADF)
                  : const Color(0xFFF3DFD8),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      _picked!.correct
                          ? Icons.check_circle_rounded
                          : Icons.lightbulb_rounded,
                      size: 18,
                      color:
                          _picked!.correct ? TmsColors.green : TmsColors.clay,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      _picked!.correct
                          ? 'Best fit: ${pickedVerse.reference}'
                          : 'Not the best fit here',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 13.5,
                        color: _picked!.correct
                            ? TmsColors.green
                            : TmsColors.clay,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  _picked!.feedback,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: TmsColors.ink,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  '${pickedVerse.id} · ${pickedVerse.reference} (ESV)',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: TmsColors.inkSoft,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  pickedVerse.text,
                  style: const TextStyle(
                    fontFamily: 'serif',
                    fontSize: 15,
                    height: 1.5,
                    color: TmsColors.ink,
                  ),
                ),
                if (!_picked!.correct) ...[
                  const SizedBox(height: 12),
                  const Divider(height: 1),
                  const SizedBox(height: 10),
                  Text(
                    'The best verse here: ${correctVerse.id} · ${correctVerse.reference}',
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w800,
                      color: TmsColors.teal,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    correctVerse.note,
                    style: const TextStyle(
                      fontSize: 13.5,
                      height: 1.45,
                      color: TmsColors.teal,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _next,
              icon: const Icon(Icons.arrow_forward_rounded),
              label: Text(_step + 1 >= total
                  ? 'Finish walkthrough'
                  : 'Next step'),
            ),
          ),
        ],
      ],
    );
  }

  Widget _optionTile(ScenarioOption opt, ScenarioStep step) {
    final verse = appData.versesById[opt.verse]!;
    final picked = _picked;
    final isPicked = picked == opt;
    final showCorrect = picked != null && opt.correct;

    Color border = TmsColors.line;
    Color bg = const Color(0xFFFCF9F1);
    if (showCorrect) {
      border = TmsColors.green;
      bg = const Color(0xFFEAF3EC);
    } else if (isPicked) {
      border = TmsColors.clay;
      bg = const Color(0xFFFBF1ED);
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: picked == null ? () => _choose(opt) : null,
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: border, width: showCorrect ? 1.6 : 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${verse.id} · ${verse.reference}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                        color: TmsColors.teal,
                      ),
                    ),
                  ),
                  if (showCorrect)
                    const Icon(Icons.check_circle_rounded,
                        size: 18, color: TmsColors.green)
                  else if (isPicked)
                    const Icon(Icons.cancel_rounded,
                        size: 18, color: TmsColors.clay)
                  else
                    const Icon(Icons.circle_outlined,
                        size: 17, color: TmsColors.line),
                ],
              ),
              const SizedBox(height: 5),
              Text(
                verse.text,
                style: const TextStyle(
                  fontFamily: 'serif',
                  fontSize: 14.5,
                  height: 1.45,
                  color: TmsColors.inkSoft,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
