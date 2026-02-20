import 'package:flutter/material.dart';

class GradientScaffold extends StatelessWidget {
  final PreferredSizeWidget? appBar;
  final Widget? body;
  final Widget? child;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final Widget? bottomNavigationBar;
  final bool extendBody;
  final bool resizeToAvoidBottomInset;

  const GradientScaffold({
    super.key,
    this.appBar,
    this.body,
    this.child,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.bottomNavigationBar,
    this.extendBody = false,
    this.resizeToAvoidBottomInset = true,
  });

  @override
  Widget build(BuildContext context) {
    final usesChildOnly =
        child != null &&
        appBar == null &&
        body == null &&
        bottomNavigationBar == null;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Color(0xFFF1B07A),
            Color(0xFFF6F1EC),
            Color(0xFFD7E6F1),
            Color(0xFF6C82B6),
          ],
          stops: [0.0, 0.42, 0.7, 1.0],
        ),
      ),
      child: usesChildOnly
          ? child
          : Scaffold(
              backgroundColor: Colors.transparent,
              appBar: appBar,
              body: body,
              floatingActionButton: floatingActionButton,
              floatingActionButtonLocation: floatingActionButtonLocation,
              bottomNavigationBar: bottomNavigationBar,
              extendBody: extendBody,
              resizeToAvoidBottomInset: resizeToAvoidBottomInset,
            ),
    );
  }
}
