import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/goal.dart';
import '../theme/app_colors.dart';

class GoalTile extends StatelessWidget {
  final Goal goal;
  final VoidCallback? onToggle;

  const GoalTile({super.key, required this.goal, this.onToggle});

  @override
  Widget build(BuildContext context) {
    final isDone = goal.isDone;
    return GestureDetector(
      onTap: onToggle,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border, width: 1.5),
        ),
        child: Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDone ? AppColors.successDot : AppColors.upcomingDot,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                goal.title,
                style: GoogleFonts.nunito(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: isDone ? AppColors.textMuted : AppColors.textPrimary,
                  decoration: isDone ? TextDecoration.lineThrough : null,
                  decorationColor: AppColors.textMuted,
                ),
              ),
            ),
            if (!isDone && goal.dueDate != null) ...[
              const SizedBox(width: 8),
              Text(
                _formatDue(goal.dueDate!),
                style: GoogleFonts.nunito(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textMutedLight,
                ),
              ),
            ],
            const SizedBox(width: 8),
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDone ? AppColors.success : AppColors.border,
              ),
              child: Icon(
                isDone ? Icons.check : Icons.circle_outlined,
                size: 14,
                color: isDone ? const Color(0xFF5a9e6e) : AppColors.textMutedLight,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDue(DateTime date) {
    final now = DateTime.now();
    final diff = date.difference(now).inDays;
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Tomorrow';
    if (diff < 0) return 'Overdue';
    return 'in $diff days';
  }
}
