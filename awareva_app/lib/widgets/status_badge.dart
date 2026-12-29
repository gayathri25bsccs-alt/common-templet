import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../utils/progress_helpers.dart';

/// Small pill that communicates a status with color and text.
class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.label,
    required this.color,
    this.icon,
  });

  /// Builds a badge for a quiz [TopicStatus].
  factory StatusBadge.forStatus(TopicStatus status) {
    switch (status) {
      case TopicStatus.completed:
        return const StatusBadge(
          label: 'Completed',
          color: AppColors.success,
          icon: Icons.check_circle_outline,
        );
      case TopicStatus.inProgress:
        return const StatusBadge(
          label: 'In progress',
          color: AppColors.warning,
          icon: Icons.timelapse,
        );
      case TopicStatus.notStarted:
        return const StatusBadge(
          label: 'Not started',
          color: AppColors.info,
          icon: Icons.radio_button_unchecked,
        );
    }
  }

  final String label;
  final Color color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: const BorderRadius.all(Radius.circular(999)),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 5),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}
