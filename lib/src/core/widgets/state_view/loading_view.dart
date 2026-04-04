import 'package:flutter/material.dart';
import 'state_view_config.dart';

/// 默认加载页实现
class DefaultLoadingView implements ILoadingView {
  const DefaultLoadingView();

  @override
  Widget buildLoadingView(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }
}
