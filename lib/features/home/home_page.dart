import 'package:flutter/material.dart';
import 'package:rayenglish/features/home/desktop/home_page_desktop.dart';
import 'package:rayenglish/widgets/responsive_layout.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    this.child,
  });

  final Widget? child;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: SizedBox(),
      desktop: HomeDesktopView(
        child: widget.child,
      ),
      tablet: SizedBox(),
    );
  }
}
