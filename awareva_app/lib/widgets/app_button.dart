import 'package:material_ui/material_ui.dart';

/// Visual variants for [AppButton].
enum AppButtonVariant { primary, secondary, outline, danger }

/// Shared button with a guaranteed 44px minimum tap target.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = AppButtonVariant.primary,
    this.isLoading = false,
    this.expanded = false,
  });

  /// Minimum height and width for comfortable tapping.
  static const double minTapTarget = 44;

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final AppButtonVariant variant;
  final bool isLoading;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDisabled = onPressed == null || isLoading;

    final Color background;
    final Color foreground;
    final Color? sideColor;

    switch (variant) {
      case AppButtonVariant.primary:
        background = scheme.primary;
        foreground = scheme.onPrimary;
        sideColor = null;
      case AppButtonVariant.secondary:
        background = scheme.secondary;
        foreground = scheme.onSecondary;
        sideColor = null;
      case AppButtonVariant.outline:
        background = Colors.transparent;
        foreground = scheme.primary;
        sideColor = scheme.outline;
      case AppButtonVariant.danger:
        background = scheme.error;
        foreground = scheme.onError;
        sideColor = null;
    }

    final shape = RoundedRectangleBorder(
      borderRadius: const BorderRadius.all(Radius.circular(14)),
      side: sideColor == null
          ? BorderSide.none
          : BorderSide(color: sideColor),
    );

    final padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 12);
    final textStyle = Theme.of(context)
        .textTheme
        .labelLarge
        ?.copyWith(fontWeight: FontWeight.w600, color: foreground);

    final child = isLoading
        ? SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2.4,
              valueColor: AlwaysStoppedAnimation<Color>(foreground),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 20, color: foreground),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  label,
                  style: textStyle,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          );

    final button = ConstrainedBox(
      constraints: const BoxConstraints(
        minWidth: minTapTarget,
        minHeight: minTapTarget,
      ),
      child: TextButton(
        onPressed: isDisabled ? null : onPressed,
        style: TextButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          disabledBackgroundColor: background.withValues(alpha: 0.38),
          disabledForegroundColor: foreground.withValues(alpha: 0.7),
          shape: shape,
          padding: padding,
          minimumSize: const Size(minTapTarget, minTapTarget),
          tapTargetSize: MaterialTapTargetSize.padded,
        ),
        child: child,
      ),
    );

    return expanded
        ? SizedBox(width: double.infinity, child: button)
        : button;
  }
}
