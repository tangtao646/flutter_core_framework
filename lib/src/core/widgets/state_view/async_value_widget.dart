import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'state_view_config.dart';

class AsyncValueWidget<T> extends StatelessWidget {
  final AsyncValue<T> value;
  final Widget Function(T data) data;
  final VoidCallback? onRetry;
  final bool showLoadingOnRefresh;
  final bool autoHandleEmpty;
  final bool autoHandleError;
  final Widget Function()? loadingBuilder;
  final Widget Function(Object error, StackTrace? stackTrace)? errorBuilder;
  final Widget Function()? emptyBuilder;
  final void Function(Object error, StackTrace? stackTrace)? onError;
  final String emptyMessage;

  const AsyncValueWidget({
    super.key,
    required this.value,
    required this.data,
    this.onRetry,
    this.showLoadingOnRefresh = true,
    this.autoHandleEmpty = true,
    this.autoHandleError = true,
    this.emptyMessage = 'No data available',
    this.loadingBuilder,
    this.errorBuilder,
    this.emptyBuilder,
    this.onError,
  });

  bool _isDataEmpty(T d) {
    if (d == null) return true;
    if (d is Iterable) return d.isEmpty;
    if (d is Map) return d.isEmpty;
    return false;
  }

  Widget _buildDataWithEmptyCheck(BuildContext context, T d) {
    if (autoHandleEmpty && _isDataEmpty(d)) {
      return emptyBuilder?.call() ??
          StateViewConfig.instance.emptyView.buildEmptyView(
            context,
            emptyMessage,
            onRetry,
          );
    }
    return data(d);
  }

  @override
  Widget build(BuildContext context) {
    return value.when(
      skipLoadingOnRefresh: !showLoadingOnRefresh,
      data: (d) => _buildDataWithEmptyCheck(context, d),
      error: (e, st) {
        if (autoHandleError && value.hasValue) {
          // Trigger side effect if provided
          if (onError != null) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              onError!(e, st);
            });
          }
          return _buildDataWithEmptyCheck(context, value.value as T);
        }
        return errorBuilder?.call(e, st) ??
            StateViewConfig.instance.errorView.buildErrorView(
              context,
              e,
              st,
              onRetry,
            );
      },
      loading: () =>
          loadingBuilder?.call() ??
          StateViewConfig.instance.loadingView.buildLoadingView(context),
    );
  }
}
