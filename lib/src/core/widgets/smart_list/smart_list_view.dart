import 'package:flutter/material.dart';
import 'package:easy_refresh/easy_refresh.dart';
import '../state_view/state_view_config.dart';

class SmartListView<T> extends StatelessWidget {
  final List<T> items;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final Future<void> Function()? onRefresh;
  final Future<void> Function()? onLoadMore;
  final bool enablePullDown;
  final bool enablePullUp;
  final Widget? emptyWidget;
  final Header? header;
  final Footer? footer;
  final VoidCallback? onRetry;
  final EdgeInsets? padding;

  const SmartListView({
    super.key,
    required this.items,
    required this.itemBuilder,
    this.onRefresh,
    this.onLoadMore,
    this.enablePullDown = true,
    this.enablePullUp = true,
    this.emptyWidget,
    this.header,
    this.footer,
    this.onRetry,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    // Get header/footer from config if not provided locally
    final effectiveHeader =
        header ??
        StateViewConfig.instance.headerView?.buildHeader(context) ??
        const ClassicHeader();
    final effectiveFooter =
        footer ??
        StateViewConfig.instance.footerView?.buildFooter(context) ??
        const ClassicFooter();

    if (items.isEmpty) {
      final effectiveEmptyWidget =
          emptyWidget ??
          StateViewConfig.instance.emptyView.buildEmptyView(
            context,
            'No data available',
            onRetry,
          );

      return EasyRefresh(
        header: effectiveHeader,
        onRefresh: enablePullDown ? onRefresh : null,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.7,
            child: effectiveEmptyWidget,
          ),
        ),
      );
    }

    return EasyRefresh(
      header: effectiveHeader,
      footer: effectiveFooter,
      onRefresh: enablePullDown ? onRefresh : null,
      onLoad: enablePullUp ? onLoadMore : null,
      child: ListView.builder(
        padding: padding,
        itemCount: items.length,
        itemBuilder: (context, index) {
          return itemBuilder(context, items[index], index);
        },
      ),
    );
  }
}
