import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:rayenglish/core/theme/app_theme.dart';

class RayButton extends StatefulWidget {
  final Function()? onPressed;
  final String text;
  final bool isLoading;
  final Color? color;

  final EdgeInsets? margin;

  const RayButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.isLoading = false,
    this.margin,
    this.color,
  });

  @override
  State<RayButton> createState() => _RayButtonState();
}

class _RayButtonState extends State<RayButton> {
  @override
  Widget build(BuildContext context) {
    final margin =
        widget.margin ?? EdgeInsets.only(top: 0, left: 0, right: 0, bottom: 10);
    return Container(
      height: 45,

      margin: margin,
      child: ElevatedButton(
        onPressed: widget.isLoading ? null : widget.onPressed,

        style: ElevatedButton.styleFrom(
          disabledBackgroundColor:
              widget.color?.withAlpha(100) ??
              AppTheme.primaryColor.withAlpha(100),

          elevation: 0,
          backgroundColor: widget.color ?? AppTheme.primaryColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(15),
          ),
        ),
        child: widget.isLoading
            ? LoadingAnimationWidget.fourRotatingDots(
                color: Colors.white,
                size: 24,
              )
            : Text(
                widget.text,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }
}
