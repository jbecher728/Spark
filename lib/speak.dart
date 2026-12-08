import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'course.dart';
import 'course_content.dart';
import 'progress.dart';
import 'quiz.dart';
import 'quiz_content.dart';
import 'scroll_tabs.dart';
import 'speak_content.dart';

String _dayKey(DateTime d) {
  String two(int n) => n.toString().padLeft(2, '0');
  return '${d.year}-${two(d.month)}-${two(d.day)}';
}

DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

/// Same item for everyone on a given day.
int _dailyIndex(int length, {int salt = 0}) {
  final d = _dateOnly(DateTime.now());
  final days = d.difference(DateTime(2026, 1, 1)).inDays;
  return ((days * 7919 + salt) % length + length) % length;
}

const _fullKey = 'speak_full_days';
const _talksKey = 'speak_talks';
const _usedKey = 'speak_used_words';
const _wordBestKey = 'speak_wordquiz_best';

class SpeakPage extends StatefulWidget {
  const SpeakPage({super.key});
  @override
  State<SpeakPage> createState() => _SpeakPageState();
}

class _SpeakPageState extends State<SpeakPage> {
  SharedPreferences? _p;
  final _rng = Random();

  late int _twister = _dailyIndex(tongueTwisters.length, salt: 3);
  late int _word = _dailyIndex(words.length, salt: 11);
  late int _topic = _rng.nextInt(talkTopics.length);
  int _structure = 0;

  // timer
  int _length = 60;
  int _left = 60;
  Timer? _timer;
  bool _running = false;
  int _fillers = 0;
  int _spoken = 0;

  static const _tabs = ['Course', 'Drills', 'Talk', 'Words', 'Test'];

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      if (mounted) setState(() => _p = p);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _today => _dayKey(DateTime.now());
  Set<String> _set(String key) => (_p?.getStringList(key) ?? []).toSet();

  void _toggle(String key, String id, bool on) {
    final s = _set(key);
    on ? s.add(id) : s.remove(id);
    _p?.setStringList(key, s.toList());
    setState(() {});
  }

  void _toggleDrill(String id, bool on) {
    final key = 'speak_day_$_today';
    _toggle(key, id, on);
    final full = _set(key).containsAll(dailyDrills.map((d) => d.id));
    _toggle(_fullKey, _today, full);
  }

  void _tickDrill(String id) {
    if (!_set('speak_day_$_today').contains(id)) _toggleDrill(id, true);
  }

  int get _streak {
    final full = _set(_fullKey);
    var d = _dateOnly(DateTime.now());
    if (!full.contains(_dayKey(d))) d = d.subtract(const Duration(days: 1));
    var n = 0;
    while (full.contains(_dayKey(d))) {
      n++;
      d = d.subtract(const Duration(days: 1));
    }
    return n;
  }

  void _copy(String text) {
    Clipboard.setData(ClipboardData(text: text));
    _toast('Copied');
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(msg)));
  }

  int _another(int current, int length) {
    if (length < 2) return current;
    var n = current;
    while (n == current) {
      n = _rng.nextInt(length);
    }
    return n;
  }

  // ---------- timer ----------

  void _start() {
    _timer?.cancel();
    setState(() {
      _left = _length;
      _running = true;
      _fillers = 0;
      _spoken = 0;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      setState(() {
        _left--;
        _spoken++;
        if (_left <= 0) {
          _running = false;
          t.cancel();
          HapticFeedback.mediumImpact();
        }
      });
    });
  }

  void _stop() {
    _timer?.cancel();
    setState(() => _running = false);
  }

  void _saveTalk() {
    final list = _p?.getStringList(_talksKey) ?? [];
    list.add(
        '${DateTime.now().toIso8601String()}|$_spoken|$_fillers|${talkTopics[_topic].replaceAll('|', ' ')}');
    _p?.setStringList(_talksKey, list);
    _tickDrill('talk');
    setState(() {
      _spoken = 0;
      _fillers = 0;
      _left = _length;
    });
    _toast('Saved. One-minute talk ticked off for today.');
  }

  // ---------- building blocks ----------

  Widget _page(List<Widget> children) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 48),
            children: children,
          ),
        ),
      );

  Widget _para(String text) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Text(text, style: const TextStyle(fontSize: 16, height: 1.45)),
      );

  Widget _heading(String text) => Padding(
        padding: const EdgeInsets.only(top: 20, bottom: 8),
        child: Text(text,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w700)),
      );

  Widget _card(List<Widget> children, {VoidCallback? onTap, Color? color}) => Card(
        elevation: 0,
        margin: const EdgeInsets.symmetric(vertical: 6),
        color: color ?? Theme.of(context).colorScheme.surfaceContainerLow,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, children: children),
          ),
        ),
      );

  // ---------- Course ----------

  Widget _courseTab() {
    final done = _set(lessonsDoneKey);
    final scheme = Theme.of(context).colorScheme;
    final all = [for (final m in speakModules) ...lessonIndexes(m)];
    final finished = all.where((i) => done.contains('$i')).length;
    return _page([
      Text('The Speak Course',
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(fontWeight: FontWeight.w700)),
      _para(speakIntro),
      const SizedBox(height: 8),
      LinearProgressIndicator(
          value: all.isEmpty ? 0 : finished / all.length,
          borderRadius: BorderRadius.circular(4)),
      const SizedBox(height: 4),
      Text('$finished of ${all.length} lessons done · ${speakModules.length} modules',
          style: Theme.of(context).textTheme.bodySmall),
      const SizedBox(height: 8),
      for (var mi = 0; mi < speakModules.length; mi++)
        Builder(builder: (_) {
          final m = speakModules[mi];
          final idx = lessonIndexes(m);
          final d = idx.where((i) => done.contains('$i')).length;
          final q = quizFor(m);
          final hist = q == null ? <Attempt>[] : quizHistory(_p, q.id);
          final best = (q == null || hist.isEmpty)
              ? ''
              : ' · quiz best ${_p?.getInt(quizBestKey(q.id)) ?? hist.last.score}/${q.questions.length}';
          return _card([
            Row(children: [
              CircleAvatar(
                radius: 16,
                backgroundColor:
                    d == idx.length ? scheme.primary : scheme.secondaryContainer,
                child: d == idx.length
                    ? Icon(Icons.check, size: 18, color: scheme.onPrimary)
                    : Text('${mi + 1}',
                        style: TextStyle(color: scheme.onSecondaryContainer)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(m.title,
                    style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
              ),
              const Icon(Icons.chevron_right),
            ]),
            const SizedBox(height: 6),
            Text(m.blurb),
            const SizedBox(height: 6),
            Text('$d/${idx.length} lessons$best',
                style: Theme.of(context).textTheme.bodySmall),
          ], onTap: () => openModule(context, m, onDone: () => setState(() {})));
        }),
    ]);
  }

  // ---------- Drills ----------

  Widget _drillsTab() {
    final scheme = Theme.of(context).colorScheme;
    final done = _set('speak_day_$_today');
    final full = _set(_fullKey);
    final now = _dateOnly(DateTime.now());
    final monday = now.subtract(Duration(days: now.weekday - 1));
    const letters = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    final count = dailyDrills.where((d) => done.contains(d.id)).length;
    return _page([
      _para('About ten minutes a day. Tick each drill as you go.'),
      _card([
        Text('Today’s tongue twister',
            style: TextStyle(color: scheme.onPrimaryContainer, fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        Text(tongueTwisters[_twister],
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                height: 1.3, color: scheme.onPrimaryContainer, fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        Text('Five times: slow and crisp first, then faster without dropping sounds.',
            style: TextStyle(color: scheme.onPrimaryContainer)),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: () =>
                setState(() => _twister = _another(_twister, tongueTwisters.length)),
            icon: const Icon(Icons.shuffle),
            label: const Text('Another'),
          ),
        ),
      ], color: scheme.primaryContainer),
      _heading('Today’s drills  ·  $count of ${dailyDrills.length}'),
      _card([
        for (final d in dailyDrills)
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: done.contains(d.id),
            onChanged: (v) => _toggleDrill(d.id, v ?? false),
            title: Text(d.title,
                style: TextStyle(
                    decoration:
                        done.contains(d.id) ? TextDecoration.lineThrough : null)),
            subtitle: Text(d.how),
          ),
      ]),
      _card([
        Row(children: [
          Icon(Icons.record_voice_over, color: scheme.primary),
          const SizedBox(width: 8),
          Text('Practice streak: $_streak day${_streak == 1 ? '' : 's'}',
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
        ]),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (var i = 0; i < 7; i++)
              Builder(builder: (_) {
                final d = monday.add(Duration(days: i));
                final on = full.contains(_dayKey(d));
                return Column(children: [
                  Text(letters[i], style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: 4),
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: on ? scheme.primary : null,
                      border: Border.all(
                          color: d == now ? scheme.primary : scheme.outlineVariant,
                          width: d == now ? 2 : 1),
                    ),
                    child: on
                        ? Icon(Icons.check, size: 18, color: scheme.onPrimary)
                        : null,
                  ),
                ]);
              }),
          ],
        ),
        const SizedBox(height: 10),
        Text('A day counts when all five drills are ticked.',
            style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
      ]),
      _heading('Tip'),
      _card([
        const Text(
            'Record yourself once a week reading the same paragraph and doing a one-minute talk. Listening back is the fastest way to hear your pace, fillers and endings.'),
      ]),
    ]);
  }

  // ---------- Talk ----------

  Widget _talkTab() {
    final scheme = Theme.of(context).colorScheme;
    final s = structures[_structure];
    final talks = _p?.getStringList(_talksKey) ?? [];
    final mm = (_left ~/ 60).toString();
    final ss = (_left % 60).toString().padLeft(2, '0');
    return _page([
      _para(
          'Get a topic, pick a structure, start the timer and talk out loud. Tap + every time you hear a filler word.'),
      _card([
        Text('Topic', style: TextStyle(color: scheme.onPrimaryContainer, fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        Text(talkTopics[_topic],
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                height: 1.3, color: scheme.onPrimaryContainer, fontWeight: FontWeight.w600)),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: _running
                ? null
                : () => setState(() => _topic = _another(_topic, talkTopics.length)),
            icon: const Icon(Icons.shuffle),
            label: const Text('New topic'),
          ),
        ),
      ], color: scheme.primaryContainer),
      _heading('Structure'),
      Wrap(spacing: 8, runSpacing: 4, children: [
        for (var i = 0; i < structures.length; i++)
          ChoiceChip(
            label: Text(structures[i].name),
            selected: _structure == i,
            onSelected: (_) => setState(() => _structure = i),
          ),
      ]),
      _card([
        for (var i = 0; i < s.parts.length; i++)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Text('${i + 1}. ${s.parts[i]}', style: const TextStyle(fontSize: 15)),
          ),
      ]),
      _heading('Timer'),
      _card([
        Wrap(spacing: 8, children: [
          for (final sec in [60, 90, 120])
            ChoiceChip(
              label: Text(sec == 60 ? '1 min' : sec == 90 ? '1.5 min' : '2 min'),
              selected: _length == sec,
              onSelected: _running
                  ? null
                  : (_) => setState(() {
                        _length = sec;
                        _left = sec;
                      }),
            ),
        ]),
        const SizedBox(height: 12),
        Center(
          child: Text('$mm:$ss',
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontFeatures: const [FontFeature.tabularFigures()],
                  color: _left <= 10 && _running ? scheme.error : null)),
        ),
        const SizedBox(height: 8),
        Row(children: [
          Expanded(
            child: FilledButton.icon(
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
              onPressed: _running ? _stop : _start,
              icon: Icon(_running ? Icons.stop : Icons.play_arrow),
              label: Text(_running ? 'Stop' : (_spoken > 0 ? 'Restart' : 'Start')),
            ),
          ),
        ]),
        const SizedBox(height: 16),
        Row(children: [
          const Expanded(
              child: Text('Filler words', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600))),
          IconButton.outlined(
            onPressed: _fillers > 0 ? () => setState(() => _fillers--) : null,
            icon: const Icon(Icons.remove),
          ),
          SizedBox(
            width: 48,
            child: Text('$_fillers',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
          ),
          IconButton.filled(
            onPressed: () {
              HapticFeedback.selectionClick();
              setState(() => _fillers++);
            },
            icon: const Icon(Icons.add),
          ),
        ]),
        const SizedBox(height: 4),
        Text('Listen for: ${fillerWords.join(', ')}.',
            style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
        if (!_running && _spoken > 0) ...[
          const SizedBox(height: 12),
          FilledButton.tonalIcon(
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
            onPressed: _saveTalk,
            icon: const Icon(Icons.save_outlined),
            label: Text('Save: ${_spoken}s, $_fillers filler${_fillers == 1 ? '' : 's'}'),
          ),
        ],
      ]),
      if (talks.isNotEmpty) ...[
        _heading('Your talks'),
        _card([
          for (final t in talks.reversed.take(10))
            Builder(builder: (_) {
              final p = t.split('|');
              final date = DateTime.tryParse(p[0]);
              final secs = int.tryParse(p[1]) ?? 0;
              final f = int.tryParse(p[2]) ?? 0;
              final perMin = secs == 0 ? 0.0 : f * 60 / secs;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  SizedBox(
                    width: 52,
                    child: Text(date == null ? '' : '${date.month}/${date.day}',
                        style: TextStyle(color: scheme.onSurfaceVariant)),
                  ),
                  Expanded(
                      child: Text(p.length > 3 ? p.sublist(3).join(' ') : '',
                          maxLines: 2, overflow: TextOverflow.ellipsis)),
                  const SizedBox(width: 8),
                  Text('${perMin.toStringAsFixed(1)}/min',
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                ]),
              );
            }),
          const SizedBox(height: 4),
          Text('Fillers per minute. Watch this number go down.',
              style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
        ]),
      ],
    ]);
  }

  // ---------- Words ----------

  Widget _wordsTab() {
    final scheme = Theme.of(context).colorScheme;
    final w = words[_word];
    final used = _set(_usedKey);
    final isToday = _word == _dailyIndex(words.length, salt: 11);
    final best = _p?.getInt(_wordBestKey);
    return _page([
      _card([
        Text(isToday ? 'Word of the day' : 'Word',
            style: TextStyle(color: scheme.onPrimaryContainer, fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        Text(w.word,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: scheme.onPrimaryContainer, fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        Text(w.meaning,
            style: TextStyle(fontSize: 16, color: scheme.onPrimaryContainer)),
        const SizedBox(height: 8),
        Text('“${w.example}”',
            style: TextStyle(
                fontStyle: FontStyle.italic, color: scheme.onPrimaryContainer)),
        const SizedBox(height: 8),
        Row(children: [
          FilterChip(
            label: Text(used.contains(w.word) ? 'Used it' : 'I used it'),
            selected: used.contains(w.word),
            onSelected: (v) {
              _toggle(_usedKey, w.word, v);
              if (v && isToday) _tickDrill('word');
            },
          ),
          const Spacer(),
          TextButton.icon(
            onPressed: () => setState(() => _word = _another(_word, words.length)),
            icon: const Icon(Icons.shuffle),
            label: const Text('Another'),
          ),
        ]),
      ], color: scheme.primaryContainer),
      Text('Write your own sentence with it, then use it once today.',
          style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
      _heading('Word quiz'),
      _card([
        Text('Eight random words from the list of ${words.length}. Pick the right meaning.'),
        if (best != null) ...[
          const SizedBox(height: 4),
          Text('Best: $best/8', style: Theme.of(context).textTheme.bodySmall),
        ],
        const SizedBox(height: 8),
        FilledButton.tonalIcon(
          onPressed: () async {
            await Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => _WordQuizPage(prefs: _p!)));
            setState(() {});
          },
          icon: const Icon(Icons.quiz_outlined),
          label: const Text('Start word quiz'),
        ),
      ]),
      _heading('Swap vague for precise'),
      _card([
        for (final s in swapList)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                flex: 2,
                child: Text(s[0],
                    style: TextStyle(
                        color: scheme.onSurfaceVariant,
                        decoration: TextDecoration.lineThrough)),
              ),
              Icon(Icons.arrow_forward, size: 16, color: scheme.primary),
              const SizedBox(width: 6),
              Expanded(
                  flex: 3,
                  child: Text(s[1], style: const TextStyle(fontWeight: FontWeight.w600))),
            ]),
          ),
      ]),
      if (used.isNotEmpty)
        Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text('Words you have used (${used.length})',
                style: const TextStyle(fontWeight: FontWeight.w600)),
            children: [
              Wrap(spacing: 8, runSpacing: 6, children: [
                for (final u in used.toList()..sort())
                  ActionChip(
                    label: Text(u),
                    onPressed: () {
                      final i = words.indexWhere((x) => x.word == u);
                      if (i >= 0) setState(() => _word = i);
                    },
                  ),
              ]),
            ],
          ),
        ),
      const SizedBox(height: 8),
      Align(
        alignment: Alignment.centerLeft,
        child: TextButton.icon(
          onPressed: () => _copy('${w.word}: ${w.meaning}. "${w.example}"'),
          icon: const Icon(Icons.copy, size: 18),
          label: const Text('Copy this word'),
        ),
      ),
    ]);
  }

  // ---------- Quiz ----------

  Widget _quizTab() {
    final scheme = Theme.of(context).colorScheme;
    final sets = quizSets.where((q) => q.id.startsWith('sp_')).toList();
    return _page([
      ...selfCheckBlock(context, 'Speak', _p!, () => setState(() {})),
      _para(
          'One quiz per Speak module. Four answers per question, once a day, and every score is saved. For vocabulary practice any time, use the word quiz on the Words tab.'),
      for (final q in sets)
        Builder(builder: (_) {
          final hist = quizHistory(_p, q.id);
          final n = q.questions.length;
          final today = takenToday(_p, q.id);
          final line = hist.isEmpty
              ? '$n questions · not taken yet'
              : 'Last ${hist.last.score}/$n · best ${_p?.getInt(quizBestKey(q.id)) ?? hist.last.score}/$n · ${hist.length} attempt${hist.length == 1 ? '' : 's'}';
          return _card([
            Text(q.title,
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text(line, style: TextStyle(color: scheme.onSurfaceVariant)),
            const SizedBox(height: 8),
            FilledButton.tonalIcon(
              onPressed: today
                  ? null
                  : () => openQuiz(context, q, onDone: () => setState(() {})),
              icon: Icon(today ? Icons.lock_clock : Icons.quiz_outlined),
              label: Text(today
                  ? 'Done today · retake tomorrow'
                  : hist.isEmpty
                      ? 'Take quiz'
                      : 'Retake quiz'),
            ),
          ]);
        }),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Speak'),
          actions: [progressAction(context, onReturn: () => setState(() {}))],
          bottom: const FolderTabBar(tabs: _tabs),
        ),
        body: _p == null
            ? const Center(child: CircularProgressIndicator())
            : TabBarView(children: [
                _courseTab(),
                _drillsTab(),
                _talkTab(),
                _wordsTab(),
                _quizTab(),
              ]),
      ),
    );
  }
}

// ---------- Word quiz ----------

class _WordQuizPage extends StatefulWidget {
  final SharedPreferences prefs;
  const _WordQuizPage({required this.prefs});
  @override
  State<_WordQuizPage> createState() => _WordQuizPageState();
}

class _WordQuizPageState extends State<_WordQuizPage> {
  final _rng = Random();
  late final List<Word> _qs;
  late final List<List<String>> _options;
  int _i = 0;
  int _score = 0;
  String? _picked;

  @override
  void initState() {
    super.initState();
    final pool = [...words]..shuffle(_rng);
    _qs = pool.take(8).toList();
    _options = [
      for (final w in _qs)
        ([
          w.meaning,
          ...(words.where((x) => x.word != w.word).toList()..shuffle(_rng))
              .take(3)
              .map((x) => x.meaning),
        ]..shuffle(_rng)),
    ];
  }

  void _pick(String m) {
    if (_picked != null) return;
    setState(() {
      _picked = m;
      if (m == _qs[_i].meaning) _score++;
    });
  }

  void _next() {
    if (_i + 1 >= _qs.length) {
      final best = widget.prefs.getInt(_wordBestKey) ?? 0;
      if (_score > best) widget.prefs.setInt(_wordBestKey, _score);
      setState(() => _i++);
      return;
    }
    setState(() {
      _i++;
      _picked = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final finished = _i >= _qs.length;
    return Scaffold(
      appBar: AppBar(title: const Text('Word quiz')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 48),
            children: finished
                ? [
                    const SizedBox(height: 24),
                    Center(
                      child: Text('$_score / ${_qs.length}',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(fontWeight: FontWeight.w700)),
                    ),
                    const SizedBox(height: 8),
                    Center(
                        child: Text(_score >= 7
                            ? 'Excellent. Now use them out loud.'
                            : _score >= 5
                                ? 'Good. Review the ones you missed.'
                                : 'Keep going: one word a day adds up.')),
                    const SizedBox(height: 24),
                    FilledButton(
                      style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Done'),
                    ),
                  ]
                : [
                    Text('Question ${_i + 1} of ${_qs.length}',
                        style: TextStyle(color: scheme.onSurfaceVariant)),
                    const SizedBox(height: 8),
                    Text('What does "${_qs[_i].word}" mean?',
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 16),
                    for (final o in _options[_i])
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            alignment: Alignment.centerLeft,
                            padding: const EdgeInsets.all(14),
                            backgroundColor: _picked == null
                                ? null
                                : o == _qs[_i].meaning
                                    ? scheme.primaryContainer
                                    : o == _picked
                                        ? scheme.errorContainer
                                        : null,
                          ),
                          onPressed: () => _pick(o),
                          child: Text(o, style: const TextStyle(fontSize: 15)),
                        ),
                      ),
                    if (_picked != null) ...[
                      const SizedBox(height: 8),
                      Text('“${_qs[_i].example}”',
                          style: const TextStyle(fontStyle: FontStyle.italic)),
                      const SizedBox(height: 16),
                      FilledButton(
                        style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                        onPressed: _next,
                        child: Text(_i + 1 >= _qs.length ? 'See score' : 'Next'),
                      ),
                    ],
                  ],
          ),
        ),
      ),
    );
  }
}
