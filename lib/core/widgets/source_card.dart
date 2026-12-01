import 'package:flutter/material.dart';

import '../mock/models.dart';
import '../theme/app_theme.dart';

/// Displays a playlist source and its connection status.
class SourceCard extends StatelessWidget {
  const SourceCard({
    super.key,
    required this.source,
    this.onTap,
    this.onDelete,
  });
  final PlaylistSource source;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      onTap: onTap,
      leading: Icon(
        source.type == SourceType.m3u
            ? Icons.link
            : Icons.account_tree_outlined,
      ),
      title: Text(source.name),
      subtitle: Text(
        source.type == SourceType.m3u ? 'M3U playlist' : 'Xtream Codes',
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            source.isConnected ? Icons.check_circle : Icons.error_outline,
            color: source.isConnected
                ? context.tokens.live
                : context.tokens.failed,
          ),
          if (onDelete != null)
            IconButton(
              onPressed: onDelete,
              icon: const Icon(Icons.delete_outline),
              tooltip: 'Delete',
            ),
        ],
      ),
    ),
  );
}
