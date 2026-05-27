import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../providers/user_provider.dart';

class Step2Time extends StatelessWidget {
  final VoidCallback onNext;

  const Step2Time({super.key, required this.onNext});

  static const _times = [
    '5 min',
    '10 min',
    '30 min',
    '1 hour',
    '2+ hours',
  ];

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>();
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          Text('How much time\ndo you have?', style: AppTextStyles.heading2),
          const SizedBox(height: 8),
          Text(
            'Even 5 minutes is enough to move forward 🌱',
            style: AppTextStyles.muted,
          ),
          const SizedBox(height: 32),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _times.map((t) {
              final isSelected = user.selectedTime == t;
              return GestureDetector(
                onTap: () => context.read<UserProvider>().setTime(t),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 22, vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primaryLight
                        : AppColors.surface,
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.border,
                      width: isSelected ? 2 : 1.5,
                    ),
                  ),
                  child: Text(
                    t,
                    style: GoogleFonts.nunito(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.textMuted,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onNext,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: const StadiumBorder(),
                padding: const EdgeInsets.symmetric(vertical: 18),
                elevation: 0,
              ),
              child: Text('Next →', style: AppTextStyles.button),
            ),
          ),
        ],
      ),
    );
  }
}
