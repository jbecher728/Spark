import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'course_content.dart';
import 'quiz.dart';
import 'quiz_content.dart';

/// Lesson completion is stored by the lesson's index in [lessons], so new
/// lessons must always be added at the end of that list.
const lessonsDoneKey = 'prog_lessons';

List<int> lessonIndexes(Module m) => [
      for (var i = 0; i < lessons.length; i++)
        if (m.parts.contains(lessons[i].part)) i,
    ];

QuizSet? quizFor(Module m) =>
    quizSets.where((q) => q.id == m.quizId).firstOrNull;

Future<void> openModule(BuildContext context, Module m, {VoidCallback? onDone}) async {
  await Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => ModulePage(module: m)));
  onDone?.call();
}

class ModulePage extends StatefulWidget {
  final Module module;
  const ModulePage({super.key, required this.module});
  @override
  State<ModulePage> createState() => _ModulePageState();
}

class _ModulePageState extends State<ModulePage> {
  SharedPreferences? _p;

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      if (mounted) setState(() => _p = p);
    });
  }

  Set<String> get _done => (_p?.getStringList(lessonsDoneKey) ?? []).toSet();

  void _toggle(int i, bool on) {
    final s = _done;
    on ? s.add('$i') : s.remove('$i');
    _p?.setStringList(lessonsDoneKey, s.toList());
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final m = widget.module;
    final idx = lessonIndexes(m);
    final done = _done;
    final count = idx.where((i) => done.contains('$i')).length;
    final quiz = quizFor(m);
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(m.title)),
      body: _p == null
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 48),
                  children: [
                    Text(m.blurb,
                        style: const TextStyle(fontSize: 16, height: 1.45)),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: idx.isEmpty ? 0 : count / idx.length,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    const SizedBox(height: 4),
                    Text('$count of ${idx.length} lessons done',
                        style: Theme.of(context).textTheme.bodySmall),
                    const SizedBox(height: 8),
                    for (var n = 0; n < idx.length; n++)
                      LessonCard(
                        number: n + 1,
                        lesson: lessons[idx[n]],
                        done: done.contains('${idx[n]}'),
                        onDone: (v) => _toggle(idx[n], v),
                      ),
                    if (quiz != null) ...[
                      const SizedBox(height: 16),
                      _quizButton(context, quiz, count == idx.length, scheme),
                    ],
                  ],
                ),
              ),
            ),
    );
  }

  Widget _quizButton(
      BuildContext context, QuizSet quiz, bool allDone, ColorScheme scheme) {
    final hist = quizHistory(_p, quiz.id);
    final today = takenToday(_p, quiz.id);
    final n = quiz.questions.length;
    final label = hist.isEmpty
        ? 'Take the module quiz: $n questions'
        : today
            ? 'Quiz done today (${hist.last.score}/$n) · retake tomorrow'
            : 'Retake the quiz (last ${hist.last.score}/$n)';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton.tonalIcon(
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
          onPressed: today
              ? null
              : () => openQuiz(context, quiz, onDone: () => setState(() {})),
          icon: Icon(today ? Icons.lock_clock : Icons.quiz_outlined),
          label: Text(label),
        ),
        if (!allDone && hist.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text('Tip: finish the lessons first. Quizzes are once a day.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
          ),
      ],
    );
  }
}

/// One lesson: short version, Explain, optional example, Try this, done box.
class LessonCard extends StatelessWidget {
  final int number;
  final Lesson lesson;
  final bool done;
  final ValueChanged<bool> onDone;
  const LessonCard(
      {super.key,
      required this.number,
      required this.lesson,
      required this.done,
      required this.onDone});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(vertical: 6),
      color: scheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text('$number. ${lesson.title}',
                        style: const TextStyle(
                            fontSize: 17, fontWeight: FontWeight.w700)),
                  ),
                ),
                Checkbox(value: done, onChanged: (v) => onDone(v ?? false)),
              ],
            ),
            Text(lesson.short, style: const TextStyle(fontSize: 15, height: 1.45)),
            Theme(
              data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                tilePadding: EdgeInsets.zero,
                childrenPadding: const EdgeInsets.only(bottom: 8),
                expandedAlignment: Alignment.centerLeft,
                expandedCrossAxisAlignment: CrossAxisAlignment.start,
                title: Text('Explain',
                    style: TextStyle(
                        color: scheme.primary, fontWeight: FontWeight.w600)),
                children: [
                  Text(lesson.explain,
                      style: const TextStyle(fontSize: 15, height: 1.5)),
                  if (lesson.ex != null) ...[
                    const SizedBox(height: 12),
                    ExampleView(ex: lesson.ex!),
                  ],
                ],
              ),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.bolt, size: 18, color: scheme.primary),
                const SizedBox(width: 6),
                Expanded(
                  child: Text('Try this: ${lesson.tryThis}',
                      style: const TextStyle(fontStyle: FontStyle.italic)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Shows a weaker and a stronger version side by side (stacked), as chat bubbles.
class ExampleView extends StatelessWidget {
  final Ex ex;
  const ExampleView({super.key, required this.ex});

  Widget _bubbles(BuildContext context, List<String> lines) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        for (final l in lines)
          Builder(builder: (_) {
            final me = l.startsWith('me|');
            final them = l.startsWith('them|');
            final text = me ? l.substring(3) : them ? l.substring(5) : l;
            return Align(
              alignment: me ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 3),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                constraints: const BoxConstraints(maxWidth: 300),
                decoration: BoxDecoration(
                  color: me ? scheme.primary : scheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(text,
                    style: TextStyle(
                        color: me ? scheme.onPrimary : scheme.onSurface,
                        fontSize: 14)),
              ),
            );
          }),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    Widget label(String t, Color c, IconData i) => Padding(
          padding: const EdgeInsets.only(bottom: 4, top: 4),
          child: Row(children: [
            Icon(i, size: 16, color: c),
            const SizedBox(width: 6),
            Text(t, style: TextStyle(color: c, fontWeight: FontWeight.w700)),
          ]),
        );
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: scheme.outlineVariant),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          label('Weaker', scheme.error, Icons.close),
          _bubbles(context, ex.weak),
          const SizedBox(height: 8),
          label('Stronger', scheme.primary, Icons.check),
          _bubbles(context, ex.strong),
          const SizedBox(height: 8),
          Text(ex.note,
              style: TextStyle(fontSize: 14, color: scheme.onSurfaceVariant)),
        ],
      ),
    );
  }
}
