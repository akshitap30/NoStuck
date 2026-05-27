import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../providers/goals_provider.dart';
import '../../providers/user_provider.dart';

class Step4Result extends StatelessWidget {
  final VoidCallback onDone;

  const Step4Result({super.key, required this.onDone});

  @override
  Widget build(BuildContext context) {
    final goals = context.read<GoalsProvider>();
    final user = context.read<UserProvider>();
    final neglected = goals.mostNeglectedGoal;
    final energy = user.selectedEnergy ?? 'Neutral';
    final time = user.selectedTime ?? '10 min';

    // Generate a sensible next action
    final action = neglected != null
        ? _generateAction(neglected.title, time)
        : 'Take a slow breath and pick one thing to start with.';

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          Text('Here\'s your plan ✨', style: AppTextStyles.heading2),
          const SizedBox(height: 8),
          Text("Based on how you feel — let's keep it tiny 🌱",
              style: AppTextStyles.muted),
          const SizedBox(height: 28),

          // Most neglected card
          if (neglected != null) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.amberLight,
                borderRadius: BorderRadius.circular(14),
                border:
                    Border.all(color: AppColors.amber.withAlpha(80), width: 1.5),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.amber.withAlpha(50),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Text(
                      '⚠️ Most neglected',
                      style: GoogleFonts.nunito(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF8a6200),
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    neglected.title,
                    style: GoogleFonts.nunito(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Last touched ${neglected.daysSinceLastTouched} day${neglected.daysSinceLastTouched == 1 ? '' : 's'} ago',
                    style: AppTextStyles.mutedSmall,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],

          // Your one action card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.primary, width: 2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('✨ YOUR ONE ACTION',
                    style: AppTextStyles.sectionLabel.copyWith(
                      color: AppColors.primary,
                    )),
                const SizedBox(height: 12),
                Text(
                  action,
                  style: GoogleFonts.nunito(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'You said you\'re feeling $energy and have $time — this is perfectly sized for right now.',
                  style: AppTextStyles.muted,
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onDone,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.success,
                foregroundColor: const Color(0xFF4a8a60),
                shape: const StadiumBorder(),
                padding: const EdgeInsets.symmetric(vertical: 18),
                elevation: 0,
              ),
              child: Text(
                'Done! Back to goals ✓',
                style: GoogleFonts.nunito(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF3d7a54),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  String _generateAction(String goalTitle, String timeAvailable) {
    final lower = goalTitle.toLowerCase();

    if (lower.contains('read') || lower.contains('book')) {
      return 'Open your book and read just one page.';
    }
    if (lower.contains('walk') || lower.contains('exercise')) {
      return 'Put on your shoes and step outside for $timeAvailable.';
    }
    if (lower.contains('email') || lower.contains('reply')) {
      return 'Open your inbox and reply to just one email.';
    }
    if (lower.contains('clean') || lower.contains('tidy')) {
      return 'Pick up 5 things and put them where they belong.';
    }
    if (lower.contains('report') || lower.contains('draft') ||
        lower.contains('write')) {
      return 'Open a blank document and write just one sentence.';
    }
    return 'Spend $timeAvailable on: $goalTitle — just start, don\'t finish.';
  }
}
