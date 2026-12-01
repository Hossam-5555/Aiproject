import 'package:flutter/material.dart';

import '../../core/theme/app_spacing.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/section_header.dart';

/// Introduces the two supported user-owned playlist source types.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, this.onComplete});

  final ValueChanged<String>? onComplete;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pages = PageController();
  int _page = 0;
  String? _selectedSource;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _next() {
    if (_page < 2) {
      _pages.nextPage(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOut,
      );
      return;
    }
    widget.onComplete?.call(_selectedSource ?? 'm3u');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsetsDirectional.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton(
                  onPressed: () => widget.onComplete?.call('skip'),
                  child: const Text('Skip'),
                ),
              ),
              Expanded(
                child: PageView(
                  controller: _pages,
                  onPageChanged: (value) => setState(() => _page = value),
                  children: [
                    _IntroPage(
                      icon: Icons.live_tv_outlined,
                      title: 'Your channels, your way',
                      message:
                          'Bring your own playlist and keep your viewing setup in one calm space.',
                    ),
                    _IntroPage(
                      icon: Icons.link_outlined,
                      title: 'Connect your source',
                      message:
                          'Use an M3U URL or Xtream Codes login. Nothing is bundled and nothing is fetched yet.',
                    ),
                    _SourceChoicePage(
                      selected: _selectedSource,
                      onSelected: (value) =>
                          setState(() => _selectedSource = value),
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  3,
                  (index) => _Dot(active: index == _page),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              PrimaryButton(
                label: _page == 2 ? 'Continue' : 'Next',
                onPressed: _next,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IntroPage extends StatelessWidget {
  const _IntroPage({
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 72, color: ColorScheme.of(context).primary),
        const SizedBox(height: AppSpacing.xl),
        SectionHeader(title: title),
        const SizedBox(height: AppSpacing.sm),
        Text(
          message,
          style: Theme.of(context).textTheme.bodyLarge,
          textAlign: TextAlign.center,
        ),
      ],
    ),
  );
}

class _SourceChoicePage extends StatelessWidget {
  const _SourceChoicePage({required this.selected, required this.onSelected});

  final String? selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      SectionHeader(title: 'Choose a source'),
      const SizedBox(height: AppSpacing.md),
      _ChoiceCard(
        value: 'm3u',
        title: 'Enter M3U URL',
        icon: Icons.link,
        selected: selected == 'm3u',
        onTap: () => onSelected('m3u'),
      ),
      const SizedBox(height: AppSpacing.sm),
      _ChoiceCard(
        value: 'xtream',
        title: 'Xtream Codes login',
        icon: Icons.account_tree_outlined,
        selected: selected == 'xtream',
        onTap: () => onSelected('xtream'),
      ),
    ],
  );
}

class _ChoiceCard extends StatelessWidget {
  const _ChoiceCard({
    required this.value,
    required this.title,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String value;
  final String title;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.of(context);
    return Card(
      color: selected ? scheme.secondaryContainer : null,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsetsDirectional.all(AppSpacing.md),
          child: Row(
            children: [
              Icon(
                icon,
                color: selected
                    ? scheme.onSecondaryContainer
                    : scheme.onSurfaceVariant,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              Icon(
                selected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: selected ? scheme.primary : scheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.active});
  final bool active;

  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: const Duration(milliseconds: 180),
    margin: const EdgeInsetsDirectional.symmetric(horizontal: 4),
    width: active ? 24 : 8,
    height: 8,
    decoration: BoxDecoration(
      color: active
          ? ColorScheme.of(context).primary
          : ColorScheme.of(context).outlineVariant,
      borderRadius: BorderRadius.circular(8),
    ),
  );
}
