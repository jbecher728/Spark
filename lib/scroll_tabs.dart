import 'package:flutter/material.dart';

/// Wraps a horizontal scroll view and shows arrows on the sides that have
/// more content. An arrow hides when you can't scroll any further that way.
/// Tapping an arrow scrolls most of a screen width in that direction.
class ArrowScroller extends StatefulWidget {
  final ScrollController controller;
  final Widget child; // must be a horizontal scroll view using [controller]
  final Color? background; // colour the edges fade into
  const ArrowScroller(
      {super.key, required this.controller, required this.child, this.background});

  @override
  State<ArrowScroller> createState() => _ArrowScrollerState();
}

class _ArrowScrollerState extends State<ArrowScroller> {
  bool _canLeft = false;
  bool _canRight = false;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_update);
    WidgetsBinding.instance.addPostFrameCallback((_) => _update());
  }

  @override
  void didUpdateWidget(ArrowScroller old) {
    super.didUpdateWidget(old);
    if (old.controller != widget.controller) {
      old.controller.removeListener(_update);
      widget.controller.addListener(_update);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _update());
  }

  @override
  void dispose() {
    widget.controller.removeListener(_update);
    super.dispose();
  }

  void _update() {
    if (!mounted || !widget.controller.hasClients) return;
    final p = widget.controller.position;
    if (!p.hasContentDimensions) return;
    final left = p.pixels > p.minScrollExtent + 1;
    final right = p.pixels < p.maxScrollExtent - 1;
    if (left != _canLeft || right != _canRight) {
      setState(() {
        _canLeft = left;
        _canRight = right;
      });
    }
  }

  void _scroll(int dir) {
    final p = widget.controller.position;
    final target = (p.pixels + dir * p.viewportDimension * 0.7)
        .clamp(p.minScrollExtent, p.maxScrollExtent);
    widget.controller.animateTo(target,
        duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
  }

  Widget _arrow(bool left, bool visible) {
    final scheme = Theme.of(context).colorScheme;
    final bg = widget.background ?? scheme.surface;
    return Positioned(
      top: 0,
      bottom: 0,
      left: left ? 0 : null,
      right: left ? null : 0,
      child: IgnorePointer(
        ignoring: !visible,
        child: AnimatedOpacity(
          opacity: visible ? 1 : 0,
          duration: const Duration(milliseconds: 150),
          child: Container(
            width: 44,
            alignment: left ? Alignment.centerLeft : Alignment.centerRight,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: left ? Alignment.centerLeft : Alignment.centerRight,
                end: left ? Alignment.centerRight : Alignment.centerLeft,
                colors: [bg, bg, bg.withValues(alpha: 0)],
                stops: const [0, 0.55, 1],
              ),
            ),
            child: Material(
              color: scheme.secondaryContainer,
              shape: const CircleBorder(),
              elevation: 1,
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () => _scroll(left ? -1 : 1),
                child: Padding(
                  padding: const EdgeInsets.all(3),
                  child: Icon(left ? Icons.chevron_left : Icons.chevron_right,
                      size: 22, color: scheme.onSecondaryContainer),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollMetricsNotification>(
      onNotification: (_) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _update());
        return false;
      },
      child: Stack(
        children: [
          widget.child,
          _arrow(true, _canLeft),
          _arrow(false, _canRight),
        ],
      ),
    );
  }
}

/// Folder-style tabs for an AppBar, driven by the surrounding
/// DefaultTabController. The selected tab joins the page below it.
class FolderTabBar extends StatefulWidget implements PreferredSizeWidget {
  final List<String> tabs;
  const FolderTabBar({super.key, required this.tabs});

  @override
  Size get preferredSize => const Size.fromHeight(50);

  @override
  State<FolderTabBar> createState() => _FolderTabBarState();
}

class _FolderTabBarState extends State<FolderTabBar> {
  final _scroll = ScrollController();
  late List<GlobalKey> _keys =
      List.generate(widget.tabs.length, (_) => GlobalKey());
  TabController? _tc;
  int _index = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final tc = DefaultTabController.of(context);
    if (tc != _tc) {
      _tc?.animation?.removeListener(_onAnim);
      _tc = tc;
      _index = tc.index;
      tc.animation?.addListener(_onAnim);
    }
  }

  @override
  void didUpdateWidget(FolderTabBar old) {
    super.didUpdateWidget(old);
    if (old.tabs.length != widget.tabs.length) {
      _keys = List.generate(widget.tabs.length, (_) => GlobalKey());
    }
  }

  void _onAnim() {
    final i = _tc!.animation!.value.round();
    if (i != _index) {
      setState(() => _index = i);
      // Keep the selected tab in view when the page is swiped.
      final ctx = _keys[i].currentContext;
      if (ctx != null) {
        Scrollable.ensureVisible(ctx,
            alignment: 0.5, duration: const Duration(milliseconds: 250));
      }
    }
  }

  @override
  void dispose() {
    _tc?.animation?.removeListener(_onAnim);
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final barBg = Theme.of(context).appBarTheme.backgroundColor ?? scheme.surface;
    return SizedBox(
      height: 50,
      child: Stack(
        children: [
          // The line the folder tabs sit on.
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(height: 2, color: scheme.primary),
          ),
          Positioned.fill(
            child: ArrowScroller(
            controller: _scroll,
            background: barBg,
            child: SingleChildScrollView(
              controller: _scroll,
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: SizedBox(
                height: 50,
                child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (var i = 0; i < widget.tabs.length; i++)
                    Padding(
                      key: _keys[i],
                      padding: const EdgeInsets.only(right: 4),
                      child: _tab(i, scheme),
                    ),
                ],
              ),
              ),
            ),
          ),
          ),
        ],
      ),
    );
  }

  Widget _tab(int i, ColorScheme scheme) {
    final on = i == _index;
    return Material(
      color: on ? scheme.primary : scheme.surfaceContainerHighest,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
        side: on ? BorderSide.none : BorderSide(color: scheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _tc?.animateTo(i),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          height: on ? 44 : 38,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          alignment: Alignment.center,
          child: Text(
            widget.tabs[i],
            style: TextStyle(
              fontWeight: on ? FontWeight.w700 : FontWeight.w500,
              color: on ? scheme.onPrimary : scheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}
