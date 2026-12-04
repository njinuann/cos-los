import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nawiriapp/core/themes/app_theme.dart';
import 'package:nawiriapp/features/loans/tracking/models/loan_timeline.dart';
import 'package:nawiriapp/features/stepper/loan_journey.dart';
import 'package:nawiriapp/features/stepper/loan_stepper.dart';
import 'package:nawiriapp/features/stepper/loan_steps.dart';

class LoanTimelineScreen extends StatelessWidget {
  final List<LoanTimeline> timeline;
  final LoanJourney journey;

  const LoanTimelineScreen({
    super.key,
    required this.timeline,
    required this.journey,
  });

  @override
  Widget build(BuildContext context) {
    final sortedTimeline = [...timeline]
      ..sort((a, b) {
        final aDate =
            a.actionDate ?? DateTime.fromMillisecondsSinceEpoch(0);
        final bDate =
            b.actionDate ?? DateTime.fromMillisecondsSinceEpoch(0);

        return bDate.compareTo(aDate);
      });

    final currentStage =
    sortedTimeline.isNotEmpty ? sortedTimeline.first : null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Loan Progress'),
        backgroundColor: AppTheme.primaryColor,
      ),
      backgroundColor: const Color(0xFFF6F7FB),
      body:
      Column(
          children: [
          const SizedBox(height: 10),

      LoanStepper(
        journey: journey,
        currentStep: LoanStep.timeline,
      ),

      const SizedBox(height: 10),
          Expanded(
      child: timeline.isEmpty
          ? const Center(
        child: Text('No workflow activity available.'),
      )
          : ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (currentStage != null)
            _CurrentStageCard(
              stage: currentStage,
            ),

          const SizedBox(height: 20),

          const Text(
            'Application History',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 12),

          ...sortedTimeline.asMap().entries.map(
                (entry) => _TimelineItem(
              item: entry.value,
              isCurrent: entry.key == 0,
              isLast: entry.key == sortedTimeline.length - 1,
            ),
          ),
        ],
      ),
          ),
      ],
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final LoanTimeline item;
  final bool isCurrent;
  final bool isLast;

  const _TimelineItem({
    required this.item,
    required this.isCurrent,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 32,
            child: Column(
              children: [
                Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isCurrent
                        ? AppTheme.primaryColor
                        : Colors.green,
                  ),
                  child: isCurrent
                      ? null
                      : const Icon(
                    Icons.check,
                    size: 10,
                    color: Colors.white,
                  ),
                ),

                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: Colors.grey.shade300,
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 18),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.action,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),

                  if (item.actionByName.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      item.actionByName,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                  ],

                  if (item.remarks.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      item.remarks,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black45,
                      ),
                    ),
                  ],

                  if (item.actionDate != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      _formatDate(item.actionDate!),
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.black38,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return DateFormat(
      'dd MMM yyyy • HH:mm',
    ).format(date.toLocal());
  }
}

class _CurrentStageCard extends StatelessWidget {
  final LoanTimeline stage;

  const _CurrentStageCard({
    required this.stage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'CURRENT STAGE',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: Colors.black45,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            stage.action,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppTheme.primaryColor,
            ),
          ),

          if (stage.remarks.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              stage.remarks,
              style: const TextStyle(
                fontSize: 13,
                color: Colors.black54,
              ),
            ),
          ],

          if (stage.actionByName.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              'Handled by ${stage.actionByName}',
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black45,
              ),
            ),
          ],
        ],
      ),
    );
  }
}