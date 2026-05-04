import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'base_platform_widget. dart.dart';


class LoadingSpinner extends BasePlatformWidget<Center, Center> {
  final Color? color;
  final double? size;
  const LoadingSpinner({
    super.key,
    this.color,
    this.size,
  });
  @override
  Center createCupertinoWidget(BuildContext context) {
    return Center(child: CupertinoActivityIndicator(radius: 24));
  }

  @override
  Center createMaterialWidget(BuildContext context) {
    return Center(
      child: SizedBox(
        height: (size ?? 24),
        width: (size ?? 24),
        child: CircularProgressIndicator(
          strokeWidth: 3,
          color: color,
        ),
      ),
    );
  }
}
