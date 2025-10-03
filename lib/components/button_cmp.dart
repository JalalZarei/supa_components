import 'package:flutter/material.dart';

import '../enums/button_size_enum.dart';
import '../enums/button_variant_enum.dart';

class ButtonCmp extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonVariant variant;
  final ButtonSize size;
  final Widget? leading;
  final Widget? trailing;
  final bool isLoading;
  final bool enabled; // <-- add this
  final bool fillParent;

  const ButtonCmp({
    super.key,
    required this.text,
    this.onPressed,
    this.variant = ButtonVariant.primary,
    this.size = ButtonSize.md,
    this.leading,
    this.trailing,
    this.isLoading = false,
    this.enabled = true, // default enabled
    this.fillParent = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final style = _getButtonStyle(colors);

    return TextButton(
      onPressed: (isLoading || !enabled)
          ? null
          : onPressed, // <-- disable click
      style: style,
      child: Row(
        mainAxisSize: fillParent ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (isLoading) ...[
            SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(
                  _getLoadingColor(colors),
                ),
              ),
            ),
            const SizedBox(width: 8),
          ] else if (leading != null) ...[
            leading!,
            const SizedBox(width: 8),
          ],
          Text(
            text,
            style: TextStyle(
              fontSize: _getFontSize(),
              color: enabled
                  ? _getTextColor(colors)
                  : colors.onSurface.withValues(alpha: 0.5), // <-- dim text
            ),
          ),
          if (trailing != null && !isLoading) ...[
            const SizedBox(width: 8),
            trailing!,
          ],
        ],
      ),
    );
  }

  double _getFontSize() {
    switch (size) {
      case ButtonSize.sm:
        return 14;
      case ButtonSize.md:
        return 16;
      case ButtonSize.lg:
        return 18;
    }
  }

  Color _getTextColor(ColorScheme colors) {
    switch (variant) {
      case ButtonVariant.primary:
        return colors.onPrimary;
      case ButtonVariant.destructive:
        return colors.onError;
      case ButtonVariant.outline:
      case ButtonVariant.ghost:
      case ButtonVariant.link:
        return colors.primary;
    }
  }

  Color _getLoadingColor(ColorScheme colors) {
    switch (variant) {
      case ButtonVariant.primary:
        return colors.onPrimary;
      case ButtonVariant.destructive:
        return colors.onError;
      case ButtonVariant.outline:
      case ButtonVariant.ghost:
      case ButtonVariant.link:
        return colors.primary;
    }
  }

  EdgeInsets _getPadding() {
    switch (size) {
      case ButtonSize.sm:
        return const EdgeInsets.symmetric(horizontal: 12, vertical: 8);
      case ButtonSize.md:
        return const EdgeInsets.symmetric(horizontal: 16, vertical: 12);
      case ButtonSize.lg:
        return const EdgeInsets.symmetric(horizontal: 20, vertical: 16);
    }
  }

  ButtonStyle _getButtonStyle(ColorScheme colors) {
    final foreground = enabled
        ? _getTextColor(colors)
        : colors.onSurface.withValues(alpha: 0.5);
    final background = enabled
        ? _getBackgroundColor(colors)
        : colors.onSurface.withValues(
            alpha: 0.1,
          ); // <-- dim background when disabled
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    );

    switch (variant) {
      case ButtonVariant.primary:
        return TextButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          padding: _getPadding(),
          shape: shape,
        );
      case ButtonVariant.destructive:
        return TextButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          padding: _getPadding(),
          shape: shape,
        );
      case ButtonVariant.outline:
        return TextButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: foreground,
          side: BorderSide(
            color: enabled
                ? colors.outline
                : colors.onSurface.withValues(alpha: 0.2),
          ),
          padding: _getPadding(),
          shape: shape,
        );
      case ButtonVariant.ghost:
      case ButtonVariant.link:
        if (variant == ButtonVariant.link) {
          return ButtonStyle(
            backgroundColor: const WidgetStatePropertyAll<Color>(
              Colors.transparent,
            ),
            foregroundColor: WidgetStatePropertyAll<Color>(foreground),
            overlayColor: const WidgetStatePropertyAll<Color>(
              Colors.transparent,
            ),
            padding: const WidgetStatePropertyAll<EdgeInsets>(EdgeInsets.zero),
            textStyle: WidgetStateProperty.resolveWith<TextStyle?>((states) {
              final bool hovered = states.contains(WidgetState.hovered);
              return TextStyle(
                decoration: hovered
                    ? TextDecoration.underline
                    : TextDecoration.none,
              );
            }),
          );
        }
        return TextButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: foreground,
          padding: _getPadding(),
          shape: shape,
        );
    }
  }

  Color _getBackgroundColor(ColorScheme colors) {
    switch (variant) {
      case ButtonVariant.primary:
        return colors.primary;
      case ButtonVariant.destructive:
        return colors.error;
      case ButtonVariant.outline:
      case ButtonVariant.ghost:
      case ButtonVariant.link:
        return Colors.transparent;
    }
  }
}
