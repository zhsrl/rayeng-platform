import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:rayenglish/core/theme/app_theme.dart';
import 'package:rayenglish/core/utils/responsive_helper.dart';

class RayButton extends StatefulWidget {
  final VoidCallback onPressed;
  final String text;
  final bool isLoading;

  const RayButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.isLoading = false,
  });

  @override
  State<RayButton> createState() => _RayButtonState();
}

class _RayButtonState extends State<RayButton> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      width: context.screenWidth,
      margin: EdgeInsets.only(
        bottom: 10,
      ),
      child: ElevatedButton(
        onPressed: widget.isLoading ? null : widget.onPressed,
        style: ElevatedButton.styleFrom(
          disabledBackgroundColor: AppTheme.primaryColor.withAlpha(100),

          elevation: 0,
          backgroundColor: AppTheme.primaryColor,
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
