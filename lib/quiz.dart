import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'quiz_content.dart';

String quizBestKey(String id) => 'quiz_best_$id';

/// Opens a quiz full screen. Calls [onDone] after it closes so scores refresh.
Future<void> openQuiz(BuildContext context, QuizSet set, {VoidCallback? onDone}) async {
  await Navigator.of(context).push(
    MaterialPageRoute(builder: (_) => QuizPage(set: set)),
  );
  onDone?.call();
}

class QuizPage extends StatefulWidget {
  final QuizSet set;
  const QuizPage({super.key, required this.set});
  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final _rng = Random();
  late List<QuizQ> _order;
  late List<String> _options;
  int _i = 0;
  int _score = 0;
  String? _picked;
  bool _finished = false;
  int _best = 0;

  @override
  void initState() {
    super.initState();
    _start();
    SharedPreferences.getInstance().then((p) {
      if (mounted) setState(() => _best = p.getInt(quizBestKey(widget.set.id)) ?? 0);
    });
  }

  void _start() {
    _order = [...widget.set.questions]..shuffle(_rng);
    _i = 0;
    _score = 0;
    _finished = false;
    _load();
  }

  void _load() {
    final q = _order[_i];
    _options = [q.correct, ...q.wrong]..shuffle(_rng);
    _picked = null;
  }

  void _pick(String option) {
    if (_picked != null) return;
    setState(() {
      _picked = option;
      if (option == _order[_i].correct) _score++;
    });
  }

  Future<void> _next() async {
    if (_i + 1 < _order.length) {
      setState(() {
        _i++;
        _load();
      });
      return;
    }
    final p = await SharedPreferences.getInstance();
    final prev = p.getInt(quizBestKey(widget.set.id)) ?? 0;
    if (_score > prev) await p.setInt(quizBestKey(widget.set.id), _score);
    if (!mounted) return;
    setState(() {
      _best = max(prev, _score);
      _finished = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Quiz · ${widget.set.title}')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: _finished ? _results(context) : _question(context),
          ),
        ),
      ),
    );
  }

  Widget _question(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final q = _order[_i];
    final answered = _picked != null;
    final right = _picked == q.correct;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
      children: [
        LinearProgressIndicator(
          value: (_i + (answered ? 1 : 0)) / _order.length,
          borderRadius: BorderRadius.circular(4),
        ),
        const SizedBox(height: 8),
        Text('Question ${_i + 1} of ${_order.length}',
            style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 12),
        Text(q.prompt,
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.w700, height: 1.3)),
        const SizedBox(height: 16),
        for (final o in _options) ...[
          _option(context, o, q),
          const SizedBox(height: 8),
        ],
        if (answered) ...[
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: right ? scheme.primaryContainer : scheme.errorContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(right ? 'Right.' : 'Not quite.',
                    style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: right
                            ? scheme.onPrimaryContainer
                            : scheme.onErrorContainer)),
                const SizedBox(height: 4),
                Text(q.explain,
                    style: TextStyle(
                        color: right
                            ? scheme.onPrimaryContainer
                            : scheme.onErrorContainer)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
            onPressed: _next,
            child: Text(_i + 1 < _order.length ? 'Next' : 'See score'),
          ),
        ],
      ],
    );
  }

  Widget _option(BuildContext context, String o, QuizQ q) {
    final scheme = Theme.of(context).colorScheme;
    final answered = _picked != null;
    final isCorrect = o == q.correct;
    final isPicked = o == _picked;
    Color? bg;
    Color? fg;
    IconData? icon;
    if (answered && isCorrect) {
      bg = scheme.primaryContainer;
      fg = scheme.onPrimaryContainer;
      icon = Icons.check_circle;
    } else if (answered && isPicked) {
      bg = scheme.errorContainer;
      fg = scheme.onErrorContainer;
      icon = Icons.cancel;
    }
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(56),
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        backgroundColor: bg,
        foregroundColor: fg ?? scheme.onSurface,
        disabledForegroundColor: fg ?? scheme.onSurface.withValues(alpha: 0.6),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onPressed: answered ? null : () => _pick(o),
      child: Row(
        children: [
          Expanded(
              child: Text(o, style: const TextStyle(fontSize: 16, height: 1.35))),
          if (icon != null) ...[
            const SizedBox(width: 8),
            Icon(icon, color: fg),
          ],
        ],
      ),
    );
  }

  Widget _results(BuildContext context) {
    final total = _order.length;
    final pct = (_score / total * 100).round();
    final msg = pct == 100
        ? 'Perfect. You know this section cold.'
        : pct >= 70
            ? 'Solid. Review the ones you missed and try again.'
            : 'Worth another read of this section, then retake it.';
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const SizedBox(height: 24),
        Text('$_score / $total',
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .displayMedium
                ?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        Text(msg,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text('Best: $_best / $total',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 32),
        FilledButton.icon(
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
          onPressed: () => setState(_start),
          icon: const Icon(Icons.replay),
          label: const Text('Retake (new order)'),
        ),
        const SizedBox(height: 8),
        OutlinedButton(
          style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(52)),
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Done'),
        ),
      ],
    );
  }
}
