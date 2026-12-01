import 'package:flutter/material.dart';

import '../mock/models.dart';
import '../theme/app_spacing.dart';
import 'progress_bar_chip.dart';

/// Displays a channel logo, name, now-playing information, and favorite state.
class ChannelTile extends StatelessWidget {
  const ChannelTile({
    super.key,
    required this.channel,
    this.onTap,
    this.onFavorite,
  });
  final Channel channel;
  final VoidCallback? onTap;
  final VoidCallback? onFavorite;

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.of(context);
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: scheme.secondaryContainer,
          child: Text(
            channel.name.substring(0, 1),
            style: TextStyle(color: scheme.onSecondaryContainer),
          ),
        ),
        title: Text(channel.name),
        subtitle: channel.nowPlaying == null
            ? null
            : Row(
                children: [
                  Expanded(
                    child: Text(
                      channel.nowPlaying!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  ProgressBarChip(progress: channel.progress),
                ],
              ),
        trailing: IconButton(
          onPressed: onFavorite,
          icon: Icon(channel.isFavorite ? Icons.star : Icons.star_border),
          tooltip: 'Favorite',
        ),
      ),
    );
  }
}
