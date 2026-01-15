import 'package:flutter/material.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

enum SnackbarType {
  error,
  info,
  success,
}

void showSnackbar(
  BuildContext context, {
  required SnackbarType type,
  String message = '',
}) async {
  CustomSnackBar snackbar = switch (type) {
    SnackbarType.error => CustomSnackBar.error(message: message),
    SnackbarType.info => CustomSnackBar.info(message: message),
    SnackbarType.success => CustomSnackBar.success(message: message),
  };

  showTopSnackBar(
    Overlay.of(context),
    Align(
      alignment: Alignment.topCenter,

      child: SizedBox(width: 350, height: 60, child: snackbar),
    ),
    animationDuration: Duration(milliseconds: 600),
    reverseAnimationDuration: Duration(milliseconds: 600),
    displayDuration: Duration(milliseconds: 1500),
  );
}
