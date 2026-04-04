import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'state_view_config.dart';

class AsyncValueWidget<T> extends StatelessWidget {
  final AsyncValue<T> value;
  final Widget Function(T data) data;
  final VoidCallback? onRetry;
  final bool showLoadingOnRefresh;
  final bool autoHandleEmpty;
  final Widget Function()? loadingBuilder;
  final Widget Function(Object error, StackTrace? stackTrace)? errorBuilder;
  final Widget Function()? emptyBuilder;
  final String emptyMessage;

  const AsyncValueWidget({
    super.key,
    required this.value,
    required this.data,
    this.onRetry,
    this.showLoadingOnRefresh = true,
    this.autoHandleEmpty = true,
    this.emptyMessage = 'No data available',
    this.loadingBuilder,
    this.errorBuilder,
    this.emptyBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return value.when(
      skipLoadingOnRefresh: !showLoadingOnRefresh,
      data: (d) {
        if (autoHandleEmpty && d is List && d.isEmpty) {
          return emptyBuilder?.call() ??
              StateViewConfig.instance.emptyView.buildEmptyView(
                context,
                emptyMessage,
                onRetry,
              );
        }
        return data(d);
      },
      error: (e, st) =>
          errorBuilder?.call(e, st) ??
          StateViewConfig.instance.errorView.buildErrorView(
            context,
            e,
            st,
            onRetry,
          ),
      loading: () =>
          loadingBuilder?.call() ??
          StateViewConfig.instance.loadingView.buildLoadingView(context),
    );
  }
}
