import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../app/routes/app_routes.dart';
import '../../controllers/onboarding_controller.dart';
import '../../core/platform/adaptive.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/section_header.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) => _OnboardingBody(controller: controller);
}

class _OnboardingBody extends StatefulWidget {
  const _OnboardingBody({required this.controller});

  final OnboardingController controller;

  @override
  State<_OnboardingBody> createState() => _OnboardingBodyState();
}

class _OnboardingBodyState extends State<_OnboardingBody> {
  late final PageController _pages = PageController(
    initialPage: widget.controller.pageIndex,
  );

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _next() {
    final controller = widget.controller;
    if (controller.pageIndex == OnboardingController.pageCount - 1) {
      Get.toNamed(
        AppRoutes.sourceAdd,
        arguments: {'type': controller.selectedSource ?? 'm3u'},
      );
      return;
    }
    controller.next();
    if (MediaQuery.disableAnimationsOf(context)) {
      _pages.jumpToPage(controller.pageIndex);
    } else {
      _pages.animateToPage(
        controller.pageIndex,
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOut,
      );
    }
  }

  void _skip() {
    widget.controller.skip();
    Get.offNamed(AppRoutes.home);
  }

  void _chooseSource(String value) {
    widget.controller.selectSource(value);
    Get.toNamed(AppRoutes.sourceAdd, arguments: {'type': value});
  }

  @override
  Widget build(BuildContext context) => AdaptiveScaffold(
    body: Padding(
      padding: const EdgeInsetsDirectional.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(onPressed: _skip, child: const Text('Skip')),
          ),
          Expanded(
            child: PageView(
              controller: _pages,
              onPageChanged: widget.controller.setPage,
              children: [
                const _IntroPage(
                  icon: Icons.live_tv_outlined,
                  cupertinoIcon: CupertinoIcons.tv,
                  title: 'Your channels, your way',
                  message:
                      'Bring your own playlist and keep your viewing setup in one calm space.',
                ),
                const _IntroPage(
                  icon: Icons.link_outlined,
                  cupertinoIcon: CupertinoIcons.link,
                  title: 'Connect your source',
                  message:
                      'Use an M3U URL or Xtream Codes login. Nothing is bundled and nothing is fetched yet.',
                ),
                _SourceChoicePage(
                  controller: widget.controller,
                  onSelected: _chooseSource,
                ),
              ],
            ),
          ),
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (final active in widget.controller.pageDots)
                  _Dot(
                    active: active,
                    disableAnimations: MediaQuery.disableAnimationsOf(context),
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Obx(
            () => PrimaryButton(
              label:
                  widget.controller.pageIndex ==
                      OnboardingController.pageCount - 1
                  ? 'Continue'
                  : 'Next',
              onPressed: _next,
            ),
          ),
        ],
      ),
    ),
  );
}

class _IntroPage extends StatelessWidget {
  const _IntroPage({
    required this.icon,
    required this.cupertinoIcon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final IconData cupertinoIcon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AdaptiveIcon(
          materialIcon: icon,
          cupertinoIcon: cupertinoIcon,
          size: AppSpacing.xxxl + AppSpacing.lg,
          color: ColorScheme.of(context).primary,
        ),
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
  const _SourceChoicePage({required this.controller, required this.onSelected});

  final OnboardingController controller;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      const SectionHeader(title: 'Choose a source'),
      const SizedBox(height: AppSpacing.md),
      Obx(
        () => _ChoiceCard(
          title: 'Enter M3U URL',
          icon: Icons.link,
          cupertinoIcon: CupertinoIcons.link,
          selected: controller.selectedSource == 'm3u',
          onTap: () => onSelected('m3u'),
        ),
      ),
      const SizedBox(height: AppSpacing.sm),
      Obx(
        () => _ChoiceCard(
          title: 'Xtream Codes login',
          icon: Icons.account_tree_outlined,
          cupertinoIcon: CupertinoIcons.person_2,
          selected: controller.selectedSource == 'xtream',
          onTap: () => onSelected('xtream'),
        ),
      ),
    ],
  );
}

class _ChoiceCard extends StatelessWidget {
  const _ChoiceCard({
    required this.title,
    required this.icon,
    required this.cupertinoIcon,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final IconData cupertinoIcon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.of(context);
    return Card(
      color: selected ? scheme.secondaryContainer : null,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.borderMd,
        child: Padding(
          padding: const EdgeInsetsDirectional.all(AppSpacing.md),
          child: Row(
            children: [
              AdaptiveIcon(
                materialIcon: icon,
                cupertinoIcon: cupertinoIcon,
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
              AdaptiveIcon(
                materialIcon: selected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                cupertinoIcon: selected
                    ? CupertinoIcons.largecircle_fill_circle
                    : CupertinoIcons.circle,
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
  const _Dot({required this.active, required this.disableAnimations});
  final bool active;
  final bool disableAnimations;

  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: disableAnimations
        ? Duration.zero
        : const Duration(milliseconds: 180),
    margin: const EdgeInsetsDirectional.symmetric(horizontal: AppSpacing.xxs),
    width: active ? AppSpacing.lg : AppSpacing.xs,
    height: AppSpacing.xs,
    decoration: BoxDecoration(
      color: active
          ? ColorScheme.of(context).primary
          : ColorScheme.of(context).outlineVariant,
      borderRadius: AppRadius.borderSm,
    ),
  );
}
