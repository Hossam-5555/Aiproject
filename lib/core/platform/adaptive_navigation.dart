import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

bool get isCupertinoPlatform => defaultTargetPlatform == TargetPlatform.iOS;

class AdaptiveScaffold extends StatelessWidget {
  const AdaptiveScaffold({
    super.key,
    required this.body,
    this.title,
    this.largeTitle = false,
    this.leading,
    this.actions = const [],
    this.backgroundColor,
    this.safeArea = true,
  });

  final Widget body;
  final String? title;
  final bool largeTitle;
  final Widget? leading;
  final List<Widget> actions;
  final Color? backgroundColor;
  final bool safeArea;

  @override
  Widget build(BuildContext context) {
    if (!isCupertinoPlatform) {
      return Scaffold(
        backgroundColor: backgroundColor,
        appBar: title == null
            ? null
            : AppBar(title: Text(title!), leading: leading, actions: actions),
        body: safeArea ? SafeArea(child: body) : body,
      );
    }

    final content = largeTitle && title != null
        ? CustomScrollView(
            slivers: [
              CupertinoSliverNavigationBar(
                largeTitle: Text(
                  title!,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                leading: leading,
                trailing: _actionRow(actions),
                backgroundColor: backgroundColor,
                stretch: true,
              ),
              SliverFillRemaining(
                hasScrollBody: true,
                child: safeArea ? SafeArea(top: false, child: body) : body,
              ),
            ],
          )
        : SafeArea(top: title == null, bottom: safeArea, child: body);

    return CupertinoPageScaffold(
      backgroundColor: backgroundColor,
      navigationBar: !largeTitle && title != null
          ? CupertinoNavigationBar(
              middle: Text(
                title!,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              leading: leading,
              trailing: _actionRow(actions),
              backgroundColor: backgroundColor,
            )
          : null,
      child: Material(
        color: backgroundColor ?? Theme.of(context).colorScheme.surface,
        child: content,
      ),
    );
  }

  Widget? _actionRow(List<Widget> children) => children.isEmpty
      ? null
      : Row(mainAxisSize: MainAxisSize.min, children: children);
}

class AdaptiveTabItem {
  const AdaptiveTabItem({
    required this.label,
    required this.title,
    required this.materialIcon,
    required this.cupertinoIcon,
    required this.selectedCupertinoIcon,
    required this.child,
    this.actions = const [],
  });

  final String label;
  final String title;
  final IconData materialIcon;
  final IconData cupertinoIcon;
  final IconData selectedCupertinoIcon;
  final Widget child;
  final List<Widget> actions;
}

class AdaptiveTabScaffold extends StatefulWidget {
  const AdaptiveTabScaffold({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
    required this.tabs,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final List<AdaptiveTabItem> tabs;

  @override
  State<AdaptiveTabScaffold> createState() => _AdaptiveTabScaffoldState();
}

class _AdaptiveTabScaffoldState extends State<AdaptiveTabScaffold> {
  late final CupertinoTabController _tabController = CupertinoTabController(
    initialIndex: widget.selectedIndex,
  );

  @override
  void didUpdateWidget(covariant AdaptiveTabScaffold oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_tabController.index != widget.selectedIndex) {
      _tabController.index = widget.selectedIndex;
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (isCupertinoPlatform) {
      return CupertinoTabScaffold(
        controller: _tabController,
        tabBar: CupertinoTabBar(
          items: [
            for (final tab in widget.tabs)
              BottomNavigationBarItem(
                icon: Icon(tab.cupertinoIcon),
                activeIcon: Icon(tab.selectedCupertinoIcon),
                label: tab.label,
              ),
          ],
          onTap: (index) => _select(index),
          height: 54,
          activeColor: Theme.of(context).colorScheme.primary,
          inactiveColor: Theme.of(context).colorScheme.onSurfaceVariant,
          backgroundColor: Theme.of(context).colorScheme.surface,
        ),
        tabBuilder: (context, index) {
          final tab = widget.tabs[index];
          return CupertinoTabView(
            builder: (_) => AdaptiveScaffold(
              title: tab.title,
              largeTitle: true,
              actions: tab.actions,
              body: tab.child,
            ),
          );
        },
      );
    }

    final tab = widget.tabs[widget.selectedIndex];
    return Scaffold(
      appBar: AppBar(title: Text(tab.title), actions: tab.actions),
      body: IndexedStack(
        index: widget.selectedIndex,
        children: [for (final item in widget.tabs) item.child],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: widget.selectedIndex,
        onDestinationSelected: _select,
        destinations: [
          for (final item in widget.tabs)
            NavigationDestination(
              icon: Icon(item.materialIcon),
              label: item.label,
            ),
        ],
      ),
    );
  }

  void _select(int index) {
    HapticFeedback.selectionClick();
    widget.onSelected(index);
  }
}
