import 'package:flutter/material.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'empty_view.dart';
import 'error_view.dart';
import 'loading_view.dart';

/// 空白页接口
abstract class IEmptyView {
  Widget buildEmptyView(BuildContext context, String message, VoidCallback? onRetry);
}

/// 错误页接口
abstract class IErrorView {
  Widget buildErrorView(BuildContext context, Object error, StackTrace? stackTrace, VoidCallback? onRetry);
}

/// 加载页接口
abstract class ILoadingView {
  Widget buildLoadingView(BuildContext context);
}

/// 列表刷新头接口
abstract class IHeaderView {
  Header buildHeader(BuildContext context);
}

/// 列表加载尾接口
abstract class IFooterView {
  Footer buildFooter(BuildContext context);
}

/// 全局状态视图配置管理
/// 采用面向接口设计，提供默认实现。应用层若需自定义，只需实现对应接口并在此注入即可。
class StateViewConfig {
  IEmptyView emptyView = const DefaultEmptyView();
  IErrorView errorView = const DefaultErrorView();
  ILoadingView loadingView = const DefaultLoadingView();
  IHeaderView? headerView;
  IFooterView? footerView;

  static final StateViewConfig instance = StateViewConfig._();
  StateViewConfig._();

  static void setup({
    IEmptyView? emptyView,
    IErrorView? errorView,
    ILoadingView? loadingView,
    IHeaderView? headerView,
    IFooterView? footerView,
  }) {
    if (emptyView != null) instance.emptyView = emptyView;
    if (errorView != null) instance.errorView = errorView;
    if (loadingView != null) instance.loadingView = loadingView;
    if (headerView != null) instance.headerView = headerView;
    if (footerView != null) instance.footerView = footerView;
  }
}
