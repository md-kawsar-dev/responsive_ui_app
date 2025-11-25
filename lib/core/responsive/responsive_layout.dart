import 'package:flutter/material.dart';

import 'responsive.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;
  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    if (Responsive.isMobile(context)) {
      return mobile;
    } else if (Responsive.isTablet(context)) {
      return tablet ?? Center(child: Text('No tablet layout provided'));
    } else {
      return desktop ?? Center(child: Text('No desktop layout provided'));
    }
  }
}
