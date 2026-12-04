import 'package:flutter/material.dart';
import 'package:nawiriapp/core/themes/app_theme.dart';
import 'package:nawiriapp/features/stepper/loan_flow.dart';
import 'package:nawiriapp/features/stepper/loan_journey.dart';
import 'package:nawiriapp/features/stepper/loan_steps.dart';

class LoanStepper extends StatefulWidget {
  final LoanJourney journey;
  final LoanStep currentStep;

  const LoanStepper({super.key,
  required this.journey,
  required this.currentStep,
});

  @override
  State<LoanStepper> createState() => _LoanStepperState();
}

class _LoanStepperState extends State<LoanStepper> {
  final ScrollController _scrollController = ScrollController();

  @override
  void didUpdateWidget(covariant LoanStepper oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.currentStep != widget.currentStep) {
      _scrollToCurrentStep();
    }
  }
  void _scrollToCurrentStep() {
    final steps = LoanFlow.steps(widget.journey);
    final currentIndex = steps.indexOf(widget.currentStep);

    const double stepWidth = 120;

    final screenWidth = MediaQuery.of(context).size.width;

    double targetOffset = (currentIndex * stepWidth) - (screenWidth / 2) + (stepWidth / 2);

    targetOffset = targetOffset.clamp(0.0, _scrollController.position.maxScrollExtent,);

    _scrollController.animateTo(
      targetOffset,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToCurrentStep();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final steps = LoanFlow.steps(widget.journey);
    final currentIndex = steps.indexOf(widget.currentStep);

    return SingleChildScrollView(
      controller: _scrollController,
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(steps.length, (index) {
          final completed = index < currentIndex;
          final active = index == currentIndex;

          return Row(
            children: [
              Column(
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: completed || active
                        ? AppTheme.primaryColor
                        : Colors.grey,
                    child: completed
                        ? const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 18,
                    )
                        : Text(
                      '${index + 1}',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 6),
                  SizedBox(
                    width: 70,
                    child: Text(
                      steps[index].title,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      style: const TextStyle(fontSize: 11),
                    ),
                  ),
                ],
              ),

              // Don't draw a line after the last step
              if (index != steps.length - 1)
                Container(
                  width: 50,
                  height: 2,
                  color: completed
                      ? AppTheme.primaryColor
                      : Colors.grey.shade400,
                ),
            ],
          );
        }),
      ),
    );
  }
}
