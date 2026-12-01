import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/mock/mock_data.dart';
import '../../core/mock/models.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/live_badge.dart';
import '../../core/widgets/progress_bar_chip.dart';
import '../../core/widgets/skeleton_box.dart';

/// UI-only player surface with mock controls and no media playback package.
class PlayerScreen extends StatefulWidget {
  const PlayerScreen({super.key, this.channel});

  final Channel? channel;

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  Timer? _hideTimer;
  bool _overlayVisible = true;
  bool _playing = false;
  double _progress = .42;

  Channel get _channel => widget.channel ?? MockData.channels.first;

  @override
  void initState() {
    super.initState();
    _scheduleHide();
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    super.dispose();
  }

  void _scheduleHide() {
    _hideTimer?.cancel();
    _hideTimer = Timer(const Duration(seconds: 3), () {
      if (mounted && _playing) setState(() => _overlayVisible = false);
    });
  }

  void _showOverlay() {
    setState(() => _overlayVisible = true);
    _scheduleHide();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorScheme.of(context).surface,
      body: GestureDetector(
        onTap: _showOverlay,
        onDoubleTap: () => setState(() => _playing = !_playing),
        child: SafeArea(
          child: Stack(
            fit: StackFit.expand,
            children: [
              _PlaceholderVideo(channel: _channel),
              if (_overlayVisible)
                _PlayerOverlay(
                  channel: _channel,
                  playing: _playing,
                  progress: _progress,
                  onBack: () => Navigator.of(context).maybePop(),
                  onPlayPause: () {
                    setState(() => _playing = !_playing);
                    _scheduleHide();
                  },
                  onSeek: (value) {
                    setState(() => _progress = value);
                    _scheduleHide();
                  },
                  onAudio: () => _showOptions(context, 'Audio'),
                  onSubtitles: () => _showOptions(context, 'Subtitles'),
                ),
              if (!_overlayVisible)
                const Center(child: SkeletonBox(width: 72, height: 4)),
            ],
          ),
        ),
      ),
    );
  }

  void _showOptions(BuildContext context, String title) {
    _showOverlay();
    showModalBottomSheet<void>(
      context: context,
      builder: (context) => _OptionSheet(title: title),
    );
  }
}

class _PlaceholderVideo extends StatelessWidget {
  const _PlaceholderVideo({required this.channel});
  final Channel channel;

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.of(context);
    return Container(
      color: scheme.surfaceContainerHighest,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.ondemand_video_outlined,
              size: 72,
              color: scheme.onSurfaceVariant,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(channel.name, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Video placeholder',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}

/// Reusable player control cluster for the player screen and golden tests.
class PlayerControls extends StatelessWidget {
  const PlayerControls({
    super.key,
    required this.playing,
    required this.progress,
    required this.onPlayPause,
    required this.onSeek,
    required this.onAudio,
    required this.onSubtitles,
  });

  final bool playing;
  final double progress;
  final VoidCallback onPlayPause;
  final ValueChanged<double> onSeek;
  final VoidCallback onAudio;
  final VoidCallback onSubtitles;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: ColorScheme.of(context).surface.withValues(alpha: .92),
    ),
    child: Padding(
      padding: const EdgeInsetsDirectional.all(AppSpacing.md),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                onPressed: onPlayPause,
                icon: Icon(playing ? Icons.pause : Icons.play_arrow),
                tooltip: playing ? 'Pause' : 'Play',
              ),
              Expanded(
                child: Slider(value: progress, onChanged: onSeek),
              ),
              Text(
                '${(progress * 100).round()}%',
                style: Theme.of(context).textTheme.labelMedium,
              ),
              IconButton(
                onPressed: onAudio,
                icon: const Icon(Icons.volume_up_outlined),
                tooltip: 'Audio',
              ),
              IconButton(
                onPressed: onSubtitles,
                icon: const Icon(Icons.closed_caption_outlined),
                tooltip: 'Subtitles',
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _time(progress),
                style: Theme.of(context).textTheme.labelSmall,
              ),
              Text(
                'Gesture hints: double tap to play',
                style: Theme.of(context).textTheme.labelSmall,
              ),
              Text('Live', style: Theme.of(context).textTheme.labelSmall),
            ],
          ),
        ],
      ),
    ),
  );

  String _time(double value) =>
      '00:${(value * 60).round().toString().padLeft(2, '0')}';
}

class _PlayerOverlay extends StatelessWidget {
  const _PlayerOverlay({
    required this.channel,
    required this.playing,
    required this.progress,
    required this.onBack,
    required this.onPlayPause,
    required this.onSeek,
    required this.onAudio,
    required this.onSubtitles,
  });

  final Channel channel;
  final bool playing;
  final double progress;
  final VoidCallback onBack;
  final VoidCallback onPlayPause;
  final ValueChanged<double> onSeek;
  final VoidCallback onAudio;
  final VoidCallback onSubtitles;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Row(
        children: [
          IconButton(
            onPressed: onBack,
            icon: const Icon(Icons.arrow_back),
            tooltip: 'Back',
          ),
          Expanded(
            child: Text(
              channel.name,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          const LiveBadge(),
        ],
      ),
      const Spacer(),
      PlayerControls(
        playing: playing,
        progress: progress,
        onPlayPause: onPlayPause,
        onSeek: onSeek,
        onAudio: onAudio,
        onSubtitles: onSubtitles,
      ),
    ],
  );
}

class _OptionSheet extends StatefulWidget {
  const _OptionSheet({required this.title});
  final String title;

  @override
  State<_OptionSheet> createState() => _OptionSheetState();
}

class _OptionSheetState extends State<_OptionSheet> {
  int _selected = 0;

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.lg,
        0,
        AppSpacing.lg,
        AppSpacing.lg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: AppSpacing.sm),
          for (var index = 0; index < 3; index++)
            Card(
              child: ListTile(
                onTap: () => setState(() => _selected = index),
                leading: Icon(
                  _selected == index
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  color: _selected == index
                      ? ColorScheme.of(context).primary
                      : ColorScheme.of(context).onSurfaceVariant,
                ),
                title: Text('${widget.title} option ${index + 1}'),
                subtitle: const Text('Mock selection'),
                trailing: ProgressBarChip(progress: (index + 1) / 3),
              ),
            ),
        ],
      ),
    ),
  );
}
