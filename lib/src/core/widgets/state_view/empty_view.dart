import 'package:flutter/material.dart';
import 'state_view_config.dart';

/// 默认空白页实现
class DefaultEmptyView implements IEmptyView {
  const DefaultEmptyView();

  @override
  Widget buildEmptyView(BuildContext context, String message, VoidCallback? onRetry) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onSurfaceVariant;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inbox, size: 60, color: color.withValues(alpha: 0.5)),
          const SizedBox(height: 16),
          Text(message, style: TextStyle(color: color, fontSize: 16)),
          if (onRetry != null) ...[
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: onRetry,
              child: const Text('Retry'),
            ),
          ]
        ],
      ),
    );
  }
}
