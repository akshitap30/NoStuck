import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../providers/user_provider.dart';
import '../../widgets/step_indicator.dart';
import 'step1_energy.dart';
import 'step2_time.dart';
import 'step3_tasks.dart';
import 'step4_result.dart';

class StuckFlowPage extends StatefulWidget {
  const StuckFlowPage({super.key});

  @override
  State<StuckFlowPage> createState() => _StuckFlowPageState();
}

class _StuckFlowPageState extends State<StuckFlowPage> {
  final _pageCtrl = PageController();
  int _currentStep = 0;

  void _nextStep() {
    if (_currentStep < 3) {
      _pageCtrl.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
      setState(() => _currentStep++);
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      _pageCtrl.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
      setState(() => _currentStep--);
    } else {
      Navigator.of(context).pop();
    }
  }

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: AppColors.textPrimary, size: 20),
          onPressed: _prevStep,
        ),
        title: StepIndicator(totalSteps: 4, currentStep: _currentStep),
        centerTitle: true,
      ),
      body: PageView(
        controller: _pageCtrl,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          Step1Energy(onNext: _nextStep),
          Step2Time(onNext: _nextStep),
          Step3Tasks(onNext: _nextStep),
          Step4Result(onDone: () {
            context.read<UserProvider>().resetStuckFlow();
            Navigator.of(context).pop();
          }),
        ],
      ),
    );
  }
}
