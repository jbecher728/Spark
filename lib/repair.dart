import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'course.dart';
import 'course_content.dart';
import 'quiz.dart';
import 'quiz_content.dart';
import 'repair_content.dart';
import 'reset.dart' show PlanPage, RatingCheckPage;
import 'reset_content.dart' show ResetPlan;
import 'scroll_tabs.dart';

const _checkKey = 'repair_check_hist';
const _milestoneKey = 'repair_milestones';
const _triggerKey = 'repair_triggers';

class RepairPage extends StatefulWidget {
  const RepairPage({super.key});
  @override
  State<RepairPage> createState() => _RepairPageState();
}

class _RepairPageState extends State<RepairPage> {
  SharedPreferences? _p;
  final _rng = Random();
  String _group = 'All';
  int _idea = 0;

  static const _tabs = [
    'Course',
    'Scripts',
    'Steps',
    'Reconnect',
    'Trust',
    'Check-in',
    'Quiz',
  ];

  @override
  void initState() {
    super.initState();
    _idea = _rng.nextInt(reconnectIdeas.length);
    SharedPreferences.getInstance().then((p) {
      if (mounted) setState(() => _p = p);
    });
  }

  Set<String> _set(String key) => (_p?.getStringList(key) ?? []).toSet();

  void _toggle(String key, String id, bool on) {
    final s = _set(key);
    on ? s.add(id) : s.remove(id);
    _p?.setStringList(key, s.toList());
    setState(() {});
  }

  void _copy(String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Copied')));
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

  Widget _note(String text, {bool warn = false}) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.only(top: 8, bottom: 4),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(
        color: warn ? scheme.errorContainer : scheme.surfaceContainerHigh,
        border: Border(
            left: BorderSide(color: warn ? scheme.error : scheme.primary, width: 3)),
        borderRadius: const BorderRadius.horizontal(right: Radius.circular(12)),
      ),
      child: Text(text,
          style: TextStyle(
              fontSize: 15,
              height: 1.45,
              color: warn ? scheme.onErrorContainer : null)),
    );
  }

  Widget _card(List<Widget> children, {VoidCallback? onTap}) => Card(
        elevation: 0,
        margin: const EdgeInsets.symmetric(vertical: 6),
        color: Theme.of(context).colorScheme.surfaceContainerLow,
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

  Widget _planCard(ResetPlan plan) {
    final scheme = Theme.of(context).colorScheme;
    final total = plan.sections.fold<int>(0, (a, s) => a + s.steps.length);
    final d = _set('reset_plan_${plan.id}').length;
    return _card([
      Row(children: [
        Expanded(
          child: Text(plan.title,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
        ),
        Text('$d/$total',
            style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w600)),
        const Icon(Icons.chevron_right),
      ]),
      const SizedBox(height: 4),
      Text(plan.blurb),
      const SizedBox(height: 8),
      LinearProgressIndicator(
          value: total == 0 ? 0 : d / total,
          borderRadius: BorderRadius.circular(4)),
    ], onTap: () async {
      await Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => PlanPage(plan: plan, prefs: _p!)));
      setState(() {});
    });
  }

  // ---------- Course ----------

  Widget _courseTab() {
    final done = _set(lessonsDoneKey);
    final scheme = Theme.of(context).colorScheme;
    final all = [for (final m in repairModules) ...lessonIndexes(m)];
    final finished = all.where((i) => done.contains('$i')).length;
    return _page([
      Text('The Repair Course',
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(fontWeight: FontWeight.w700)),
      _para(repairIntro),
      _note(safetyNote, warn: true),
      const SizedBox(height: 8),
      LinearProgressIndicator(
          value: all.isEmpty ? 0 : finished / all.length,
          borderRadius: BorderRadius.circular(4)),
      const SizedBox(height: 4),
      Text('$finished of ${all.length} lessons done · ${repairModules.length} modules',
          style: Theme.of(context).textTheme.bodySmall),
      const SizedBox(height: 8),
      for (var mi = 0; mi < repairModules.length; mi++)
        Builder(builder: (_) {
          final m = repairModules[mi];
          final idx = lessonIndexes(m);
          final d = idx.where((i) => done.contains('$i')).length;
          final q = quizFor(m);
          final hist = q == null ? <Attempt>[] : quizHistory(_p, q.id);
          final best = q == null
              ? ''
              : hist.isEmpty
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

  // ---------- Scripts ----------

  Widget _scriptsTab() {
    final scheme = Theme.of(context).colorScheme;
    final shown =
        scripts.where((s) => _group == 'All' || s.group == _group).toList();
    const groupNames = {
      'Starting': 'Starting a talk',
      'During': 'During an argument',
      'After': 'Afterwards',
      'Trust': 'Trust',
      'Distance': 'Long distance',
    };
    return _page([
      _para(
          'Word-for-word starting points for hard moments. Fill in the [brackets], then say it in your own voice.'),
      const SizedBox(height: 4),
      Wrap(spacing: 8, runSpacing: 4, children: [
        for (final g in ['All', ...scriptGroups])
          ChoiceChip(
            label: Text(g == 'All' ? 'All' : groupNames[g]!),
            selected: _group == g,
            onSelected: (_) => setState(() => _group = g),
          ),
      ]),
      for (final s in shown)
        _card([
          Text(s.title,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
          const SizedBox(height: 2),
          Text(s.when, style: TextStyle(color: scheme.onSurfaceVariant)),
          const SizedBox(height: 10),
          for (final line in s.lines)
            Container(
              margin: const EdgeInsets.only(bottom: 6),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text('“$line”',
                  style: TextStyle(
                      fontSize: 15, height: 1.4, color: scheme.onPrimaryContainer)),
            ),
          const SizedBox(height: 4),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.lightbulb_outline, size: 18, color: scheme.primary),
            const SizedBox(width: 6),
            Expanded(
                child:
                    Text(s.tip, style: const TextStyle(fontStyle: FontStyle.italic))),
          ]),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () => _copy(s.lines.join('\n')),
              icon: const Icon(Icons.copy, size: 18),
              label: const Text('Copy'),
            ),
          ),
        ]),
    ]);
  }

  // ---------- Steps ----------

  Widget _stepsTab() {
    final scheme = Theme.of(context).colorScheme;
    final phrases = scripts.firstWhere((s) => s.title == 'Repair phrases').lines;
    const habits = [
      ['Criticism', 'attacking who they are', 'A gentle complaint about one action'],
      ['Contempt', 'mocking, eye-rolling, sarcasm', 'Appreciation and respect'],
      ['Defensiveness', 'excuses and counter-attacks', 'Owning your part, even a small one'],
      ['Shutting down', 'going silent, walling off', 'A named break, then coming back'],
    ];
    return _page([
      _para(
          'A step-by-step way through a disagreement without damaging the relationship.'),
      _planCard(conflictPlan),
      _heading('Four habits that hurt, and what to do instead'),
      for (final h in habits)
        _card([
          Text(h[0], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          Text(h[1], style: TextStyle(color: scheme.onSurfaceVariant)),
          const SizedBox(height: 6),
          Row(children: [
            Icon(Icons.arrow_forward, size: 18, color: scheme.primary),
            const SizedBox(width: 6),
            Expanded(
                child: Text(h[2], style: const TextStyle(fontWeight: FontWeight.w600))),
          ]),
        ]),
      _heading('Repair phrases'),
      _card([
        for (final p in phrases)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(children: [
              Expanded(child: Text('“$p”', style: const TextStyle(fontSize: 15))),
              IconButton(
                  icon: const Icon(Icons.copy, size: 18),
                  onPressed: () => _copy(p)),
            ]),
          ),
        Text('If your partner offers one, take it, even if it is clumsy.',
            style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
      ]),
    ]);
  }

  // ---------- Reconnect ----------

  Widget _reconnectTab() {
    final scheme = Theme.of(context).colorScheme;
    return _page([
      _para(
          'Practical ways to bring back emotional and physical closeness, in person or at a distance.'),
      for (final p in reconnectPlans) _planCard(p),
      _heading('Reconnect idea'),
      _card([
        Text(reconnectIdeas[_idea],
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(height: 1.35, color: scheme.onSurface)),
        const SizedBox(height: 12),
        Row(children: [
          TextButton.icon(
            onPressed: () => _copy(reconnectIdeas[_idea]),
            icon: const Icon(Icons.copy),
            label: const Text('Copy'),
          ),
          const Spacer(),
          FilledButton.icon(
            onPressed: () => setState(() {
              var n = _idea;
              while (n == _idea) {
                n = _rng.nextInt(reconnectIdeas.length);
              }
              _idea = n;
            }),
            icon: const Icon(Icons.shuffle),
            label: const Text('Another'),
          ),
        ]),
      ]),
      Text('${reconnectIdeas.length} ideas, including some for long distance.',
          style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
    ]);
  }

  // ---------- Trust ----------

  Widget _trustTab() {
    return _page([
      _para(
          'Trust is rebuilt slowly, by both people. Pick the plan for your side of it.'),
      _card([
        for (final n in trustNotes)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('•  '),
              Expanded(child: Text(n, style: const TextStyle(fontSize: 15))),
            ]),
          ),
      ]),
      for (final p in trustPlans) _planCard(p),
      _note(safetyNote, warn: true),
    ]);
  }

  // ---------- Check-in ----------

  Widget _checkinTab() {
    final scheme = Theme.of(context).colorScheme;
    final hist = _p?.getStringList(_checkKey) ?? [];
    final done = _set(_milestoneKey);
    final maps = _p?.getStringList(_triggerKey) ?? [];
    return _page([
      _para(
          'Track progress week by week. Take the relationship check each week (on your own, or each of you separately) and watch the trend.'),
      _card([
        const Text('Relationship check',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        Text('${relationshipCheck.length} areas, rated 1 to 5: feeling heard, trust, fair fights, repair, appreciation, closeness, time, fun, support and a shared future.'),
        const SizedBox(height: 8),
        if (hist.isNotEmpty)
          for (final (i, h) in hist.reversed.take(8).indexed)
            Builder(builder: (_) {
              final parts = h.split('|');
              final date = DateTime.tryParse(parts[0]);
              final score = int.parse(parts[1]);
              final all = hist.reversed.toList();
              final prev = i + 1 < all.length ? int.parse(all[i + 1].split('|')[1]) : null;
              final diff = prev == null ? '' : '  (${score - prev >= 0 ? '+' : ''}${score - prev})';
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(children: [
                  Expanded(
                      child: Text(date == null
                          ? ''
                          : '${date.month}/${date.day}/${date.year}')),
                  Text('$score/${parts[2]}$diff',
                      style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: i == 0 ? scheme.primary : null)),
                ]),
              );
            }),
        const SizedBox(height: 8),
        FilledButton.tonalIcon(
          onPressed: () async {
            await Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => RatingCheckPage(
                    prefs: _p!,
                    title: 'Relationship check',
                    intro:
                        '1 = needs real work, 5 = strong. Think about the last week, not the best or worst moment.',
                    items: relationshipCheck,
                    tips: relationshipTips,
                    histKey: _checkKey)));
            setState(() {});
          },
          icon: const Icon(Icons.favorite_outline),
          label: Text(hist.isEmpty ? 'Take the check' : 'Take this week’s check'),
        ),
      ]),
      _heading('Milestones  ·  ${done.length} of ${milestones.length}'),
      _card([
        for (var i = 0; i < milestones.length; i++)
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: done.contains('$i'),
            onChanged: (v) => _toggle(_milestoneKey, '$i', v ?? false),
            title: Text(milestones[i][0],
                style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text(milestones[i][1]),
          ),
      ]),
      _heading('Trigger map'),
      _card([
        const Text(
            'After a moment where you overreacted, walk through six questions to understand your own pattern. Saved privately on this device.'),
        const SizedBox(height: 8),
        FilledButton.tonalIcon(
          onPressed: () async {
            await Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => _TriggerMapPage(prefs: _p!)));
            setState(() {});
          },
          icon: const Icon(Icons.psychology_alt_outlined),
          label: const Text('New trigger map'),
        ),
        if (maps.isNotEmpty)
          Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: EdgeInsets.zero,
              title: Text('Past maps (${maps.length})'),
              children: [
                for (final raw in maps.reversed)
                  Builder(builder: (_) {
                    Map<String, dynamic> m;
                    try {
                      m = jsonDecode(raw) as Map<String, dynamic>;
                    } catch (_) {
                      return const SizedBox.shrink();
                    }
                    final date = DateTime.tryParse(m['d'] as String? ?? '');
                    final a = List<String>.from(m['a'] as List? ?? []);
                    return Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: scheme.surfaceContainerHigh,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (date != null)
                            Text('${date.month}/${date.day}/${date.year}',
                                style: TextStyle(
                                    color: scheme.primary,
                                    fontWeight: FontWeight.w600)),
                          for (var i = 0; i < a.length && i < triggerPrompts.length; i++)
                            if (a[i].isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text('${triggerPrompts[i]} ${a[i]}'),
                              ),
                        ],
                      ),
                    );
                  }),
              ],
            ),
          ),
      ]),
    ]);
  }

  // ---------- Quiz ----------

  Widget _quizTab() {
    final scheme = Theme.of(context).colorScheme;
    final sets = quizSets.where((q) => q.id.startsWith('rp_')).toList();
    return _page([
      _para(
          'One quiz per Repair module. Four answers per question, once a day, and every score is saved so you can compare.'),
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
          title: const Text('Repair'),
          bottom: const FolderTabBar(tabs: _tabs),
        ),
        body: _p == null
            ? const Center(child: CircularProgressIndicator())
            : TabBarView(children: [
                _courseTab(),
                _scriptsTab(),
                _stepsTab(),
                _reconnectTab(),
                _trustTab(),
                _checkinTab(),
                _quizTab(),
              ]),
      ),
    );
  }
}

// ---------- Trigger map ----------

class _TriggerMapPage extends StatefulWidget {
  final SharedPreferences prefs;
  const _TriggerMapPage({required this.prefs});
  @override
  State<_TriggerMapPage> createState() => _TriggerMapPageState();
}

class _TriggerMapPageState extends State<_TriggerMapPage> {
  final _c = List.generate(triggerPrompts.length, (_) => TextEditingController());

  @override
  void dispose() {
    for (final c in _c) {
      c.dispose();
    }
    super.dispose();
  }

  void _save() {
    final vals = [for (final c in _c) c.text.trim()];
    if (vals.every((v) => v.isEmpty)) {
      Navigator.pop(context);
      return;
    }
    final list = widget.prefs.getStringList(_triggerKey) ?? [];
    list.add(jsonEncode({'d': DateTime.now().toIso8601String(), 'a': vals}));
    widget.prefs.setStringList(_triggerKey, list);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trigger map'),
        actions: [TextButton(onPressed: _save, child: const Text('Save'))],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 48),
            children: [
              const Text(
                  'Think of one recent moment that hit harder than it should have. No judging, just noticing.',
                  style: TextStyle(fontSize: 16, height: 1.45)),
              const SizedBox(height: 12),
              for (var i = 0; i < triggerPrompts.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: TextField(
                    controller: _c[i],
                    minLines: 2,
                    maxLines: 5,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                        labelText: triggerPrompts[i],
                        alignLabelWithHint: true,
                        border: const OutlineInputBorder()),
                  ),
                ),
              FilledButton(
                style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                onPressed: _save,
                child: const Text('Save trigger map'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
