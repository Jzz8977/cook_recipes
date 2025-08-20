import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../theme/app_spacing.dart';

enum StyledButtonType { primary, secondary, outline, text }

class StyledButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final StyledButtonType type;
  final bool isLoading;
  final Widget? icon;
  final bool fullWidth;

  const StyledButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = StyledButtonType.primary,
    this.isLoading = false,
    this.icon,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    Widget button;

    switch (type) {
      case StyledButtonType.primary:
        button = _buildElevatedButton(context);
        break;
      case StyledButtonType.secondary:
        button = _buildSecondaryButton(context);
        break;
      case StyledButtonType.outline:
        button = _buildOutlineButton(context);
        break;
      case StyledButtonType.text:
        button = _buildTextButton(context);
        break;
    }

    if (fullWidth) {
      return SizedBox(width: double.infinity, child: button);
    }
    return button;
  }

  Widget _buildElevatedButton(BuildContext context) {
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      child: _buildButtonContent(context),
    );
  }

  Widget _buildSecondaryButton(BuildContext context) {
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.secondaryGreen,
        foregroundColor: AppColors.textLight,
      ),
      child: _buildButtonContent(context),
    );
  }

  Widget _buildOutlineButton(BuildContext context) {
    return OutlinedButton(
      onPressed: isLoading ? null : onPressed,
      child: _buildButtonContent(context, isOutline: true),
    );
  }

  Widget _buildTextButton(BuildContext context) {
    return TextButton(
      onPressed: isLoading ? null : onPressed,
      child: _buildButtonContent(context, isText: true),
    );
  }

  Widget _buildButtonContent(BuildContext context, {bool isOutline = false, bool isText = false}) {
    if (isLoading) {
      return SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: isOutline || isText ? AppColors.primaryOrange : AppColors.textLight,
        ),
      );
    }

    List<Widget> children = [];

    if (icon != null) {
      children.add(icon!);
      children.add(const SizedBox(width: AppSpacing.sm));
    }

    children.add(Text(text));

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: children,
    );
  }
}