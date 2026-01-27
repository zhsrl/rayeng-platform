import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:heroicons/heroicons.dart';
import 'package:rayenglish/core/theme/app_theme.dart';
import 'package:rayenglish/features/home/desktop/home_page_desktop.dart';

class RayTextField extends StatefulWidget {
  const RayTextField({
    super.key,
    this.hintText,
    this.controller,
    this.suffixIcon,
    this.prefixIcon,
    this.onChanged,
    this.keyboardType,
    this.isPassword = false,
    this.enabled,
    this.bottomPadding,
    this.validator,
    this.formatters,
    this.title,
    this.maxLength,
  });

  final String? hintText;
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final void Function(String?)? onChanged;
  final TextInputType? keyboardType;
  final bool? isPassword;
  final double? bottomPadding;
  final List<TextInputFormatter>? formatters;
  final String? title;
  final int? maxLength;

  final bool? enabled;
  final String? Function(String? value)? validator;

  @override
  State<RayTextField> createState() => _RayTextFieldState();
}

class _RayTextFieldState extends State<RayTextField> {
  bool _obscured = true;

  _togglePassword() {
    setState(() {
      _obscured = !_obscured;
    });
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text(
              widget.title!,
              style: TextStyle(
                fontWeight: FontWeight.w700,
              ),
            ),
          )
        else
          SizedBox.shrink(),
        Container(
          // height: 55,
          padding: EdgeInsets.only(bottom: widget.bottomPadding ?? 0),
          margin: EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
          child: TextFormField(
            obscureText: widget.isPassword == false ? false : _obscured,
            controller: widget.controller,
            maxLength: widget.maxLength,

            keyboardType: widget.keyboardType,
            onChanged: widget.onChanged,
            enabled: widget.enabled,
            validator: widget.validator,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,

              color: Colors.white,
            ),
            maxLines: widget.isPassword == true ? 1 : null,
            // expands: true,
            inputFormatters: widget.formatters,
            // cursorColor: AppColor.white,
            decoration: InputDecoration(
              hintMaxLines: 1,
              suffixIcon: widget.isPassword == true
                  ? GestureDetector(
                      onTap: _togglePassword,
                      child: !_obscured
                          ? HeroIcon(
                              HeroIcons.eye,
                              // color: AppColor.color79,
                            )
                          : HeroIcon(
                              HeroIcons.eyeSlash,
                              // color: AppColor.color79,
                            ),
                    )
                  : widget.suffixIcon,
              prefixIcon: widget.prefixIcon,
              prefixIconColor: AppTheme.borderColor,
              filled: true,

              fillColor: AppTheme.background,
              hintStyle: TextStyle(
                color: AppTheme.borderColor,
                fontWeight: FontWeight.w500,
              ),

              hintText: widget.hintText,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 15,
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  width: 1,
                  color: AppTheme.borderColor,
                ),
                borderRadius: BorderRadius.circular(15),
              ),

              border: OutlineInputBorder(
                borderSide: BorderSide(
                  width: 1,
                  color: AppTheme.borderColor,
                ),
                borderRadius: BorderRadius.circular(15),
              ),
              disabledBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(15),
              ),
              errorBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.redAccent),
                borderRadius: BorderRadius.circular(15),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: palette.primary,
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
