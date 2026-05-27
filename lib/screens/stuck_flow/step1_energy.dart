import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../providers/user_provider.dart';

class Step1Energy extends StatefulWidget {
  final VoidCallback onNext;

  const Step1Energy({super.key, required this.onNext});

  @override
  State<Step1Energy> createState() => _Step1EnergyState();
}

class _Step1EnergyState extends State<Step1Energy> {
  static const _emojis = [
    ('😞', 'Sad'),
    ('😩', 'Tired'),
    ('😴', 'Sleepy'),
    ('😊', 'Happy'),
    ('😤', 'Mood off'),
    ('😕', 'Confused'),
  ];

  final _descCtrl = TextEditingController();

  @override
  void dispose() {
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>();
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          Text('How are you feeling?', style: AppTextStyles.heading2),
          const SizedBox(height: 8),
          Text(
            "No judgment. Just tell me what's going on right now 💛",
            style: AppTextStyles.muted,
          ),
          const SizedBox(height: 28),
          // 3×2 emoji grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.1,
            ),
            itemCount: _emojis.length,
            itemBuilder: (_, i) {
              final (emoji, label) = _emojis[i];
              final isSelected = user.selectedEnergy == label;
              return GestureDetector(
                onTap: () => context.read<UserProvider>().setEnergy(label),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primaryLight
                        : AppColors.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.border,
                      width: isSelected ? 2 : 1.5,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(emoji,
                          style: const TextStyle(fontSize: 30)),
                      const SizedBox(height: 6),
                      Text(
                        label,
                        style: GoogleFonts.nunito(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          // Optional textarea
          TextField(
            controller: _descCtrl,
            maxLines: 3,
            style: GoogleFonts.nunito(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
            decoration: InputDecoration(
              hintText: 'Or describe it in your own words... ✏️',
              hintStyle: GoogleFonts.nunito(
                color: AppColors.textMutedLight,
                fontSize: 13,
              ),
            ),
          ),
          const SizedBox(height: 28),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: widget.onNext,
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
