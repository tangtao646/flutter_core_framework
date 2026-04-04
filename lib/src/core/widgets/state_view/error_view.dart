import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../../network/api_exception.dart';
import 'state_view_config.dart';

/// 默认错误页实现
class DefaultErrorView implements IErrorView {
  const DefaultErrorView();

  String _getErrorMessage(Object error) {
    if (error is DioException) {
      if (error.error is ApiException) {
        return (error.error as ApiException).message;
      }
      return error.message ?? 'Network error occurred';
    } else if (error is ApiException) {
      return error.message;
    }
    return error.toString();
  }

  @override
  Widget buildErrorView(BuildContext context, Object error, StackTrace? stackTrace, VoidCallback? onRetry) {
    final color = Theme.of(context).colorScheme.error;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 60, color: color),
            const SizedBox(height: 16),
            Text(
              _getErrorMessage(error),
              textAlign: TextAlign.center,
              style: TextStyle(color: color, fontSize: 16),
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Try Again'),
              ),
            ]
          ],
        ),
      ),
    );
  }
}
