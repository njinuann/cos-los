import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nawiriapp/core/themes/app_theme.dart';
import 'package:nawiriapp/features/customer/providers/CustomerProvider.dart';
import 'package:nawiriapp/features/loans/tracking/presentation/loan_timeline_screen.dart';
import 'package:nawiriapp/features/loans/tracking/provider/tracking_provider.dart';
import 'package:nawiriapp/features/stepper/loan_journey.dart';
import 'package:nawiriapp/features/stepper/loan_stepper.dart';
import 'package:nawiriapp/features/stepper/loan_steps.dart';
import 'package:nawiriapp/features/workflow/detail/presentation/application_detail_screen.dart';
import 'package:nawiriapp/features/workflow/detail/provider/detail_provider.dart';
import 'package:nawiriapp/features/workflow/process/models/applications_summary.dart';
import 'package:nawiriapp/features/workflow/process/provider/wf_provider.dart';
import 'package:provider/provider.dart';

class CustomerApplicationListScreen extends StatefulWidget {
  final String title;
  final LoanJourney journey;
  final String customerNo;

  const CustomerApplicationListScreen({
    super.key,
    required this.title,
    required this.journey,
    required this.customerNo,
  });

  @override
  State<CustomerApplicationListScreen> createState() => _CustomerApplicationListScreenState();
}

class _CustomerApplicationListScreenState extends State<CustomerApplicationListScreen> {
  late Future<List<ApplicationsSummary>?> _future;
  late TrackingProvider trackingProvider;
  late DetailProvider detailProvider;

  @override
  void initState() {
    super.initState();
    trackingProvider = context.read<TrackingProvider>();
    detailProvider = context.read<DetailProvider>();
    _future = loadItems();
  }

  Future<List<ApplicationsSummary>?> loadItems() async {
    final customerProvider = context.read<CustomerProvider>();
    return customerProvider.queryCustomerApplications(widget.customerNo,);
  }

  Future<void> _refresh() async {
    setState(() {
      _future = loadItems();
    });
    await _future;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: AppTheme.primaryColor,
        elevation: 0,
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          LoanStepper(
            journey: widget.journey,
            currentStep: LoanStep.applications,
          ),
          const SizedBox(height: 10),
          Expanded(
              child: FutureBuilder<List<ApplicationsSummary>?>(
                  future: _future,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (snapshot.hasError) {
                      return _ErrorState(
                          message: snapshot.error.toString(),
                          onRetry: _refresh);
                    }

                    final items = snapshot.data ?? [];
                    if (items.isEmpty) {
                      return _EmptyState(onRetry: _refresh);
                    }
                    return RefreshIndicator(
                      onRefresh: _refresh,
                      child: ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: items.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, i) {
                          final item = items[i];

                          return _ApplicationCard(
                            item: item,
                            onTap: () async {
                              if (widget.journey == LoanJourney.tracking) {
                                showDialog(
                                  context: context,
                                  barrierDismissible: false,
                                  builder: (_) => const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                );

                                try {
                                  await trackingProvider.queryLoanTimeline(item.applicationId);

                                  if (!context.mounted) return;

                                  final loantimelines = trackingProvider.loanTimelines;

                                  print("application loan timelines is basically: $loantimelines");

                                  Navigator.of(context).pop();

                                  if (loantimelines == null) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Unable to load customer loan application details.',
                                        ),
                                      ),
                                    );
                                    return;
                                  }

                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => LoanTimelineScreen(
                                          journey: widget.journey,
                                          timeline: loantimelines),
                                    ),
                                  );
                                } catch (e) {
                                  if (!context.mounted) return;

                                  Navigator.of(context).pop();

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Failed to load customer application details.',
                                      ),
                                    ),
                                  );

                                  print(
                                      "Error loading application details: $e");
                                }
                              } else if (widget.journey == LoanJourney.document) {
                                showDialog(
                                  context: context,
                                  barrierDismissible: false,
                                  builder: (_) => const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                );

                                try {
                                  /* check time line tracking of particular selected item */
                                  await detailProvider.queryDetailService(item.applicationId);

                                  if (!context.mounted) return;
                                  final detail = detailProvider.applicationDetail;

                                  Navigator.of(context).pop();

                                  if (detail == null) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Unable to load customer loan application details.',
                                        ),
                                      ),
                                    );
                                    return;
                                  }

                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => ApplicationDetailScreen(
                                          onApprove: (applicationId, reason) => context.read<WfProvider>().approveLoanApplication(applicationId,reason,),
                                          onDecline: (applicationId, reason) => context.read<WfProvider>().declineLoanApplication(applicationId,reason,),
                                          onReturn: (applicationId, reason) => context.read<WfProvider>().returnLoanApplication(applicationId,reason,),
                                          journey: widget.journey, application: detail),
                                    ),
                                  );
                                } catch (e) {
                                  if (!context.mounted) return;
                                  Navigator.of(context).pop();

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Failed to load customer application details.',
                                      ),
                                    ),
                                  );

                                  print(
                                      "Error loading application details: $e");
                                }
                              }
                            },
                          );
                        },
                      ),
                    );
                  })),
        ],
      ),
    );
  }
}

class _ApplicationCard extends StatelessWidget {
  final ApplicationsSummary item;
  final VoidCallback? onTap;

  const _ApplicationCard({required this.item, this.onTap});

  static final _currency =
      NumberFormat.currency(locale: 'en_KE', symbol: 'KES ', decimalDigits: 0);
  static final _dateFmt = DateFormat('dd MMM yyyy, HH:mm');

  @override
  Widget build(BuildContext context) {
    final statusStyle = _statusStyle(item.status);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    item.applicationNumber,
                    style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: Color(0xFF1A1A2E)),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusStyle.color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    item.status,
                    style: TextStyle(
                        color: statusStyle.color,
                        fontSize: 11,
                        fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              item.customerName,
              style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1A1A2E)),
            ),
            Text(
              "Cust #${item.customerNumber}",
              style: const TextStyle(fontSize: 12, color: Colors.black45),
            ),
            const SizedBox(height: 10),
            const Divider(height: 1),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    item.productName,
                    style:
                        const TextStyle(fontSize: 12.5, color: Colors.black54),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  _currency.format(item.loanAmount),
                  style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.primaryColor),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              _dateFmt.format(item.createdDate),
              style: const TextStyle(fontSize: 11, color: Colors.black38),
            ),
          ],
        ),
      ),
    );
  }

  _StatusStyle _statusStyle(String status) {
    switch (status.toUpperCase()) {
      case 'SUBMITTED':
        return _StatusStyle(const Color(0xFF3C64EF));
      case 'APPROVED':
      case 'DISBURSED':
        return _StatusStyle(const Color(0xFF00A389));
      case 'REJECTED':
      case 'DECLINED':
        return _StatusStyle(const Color(0xFFE5484D));
      case 'PENDING':
      case 'UNDER_REVIEW':
        return _StatusStyle(const Color(0xFFE08A00));
      default:
        return _StatusStyle(Colors.black45);
    }
  }
}

class _StatusStyle {
  final Color color;

  _StatusStyle(this.color);
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onRetry;

  const _EmptyState({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.inbox_outlined, size: 56, color: Colors.black26),
          const SizedBox(height: 12),
          const Text("Nothing here yet",
              style: TextStyle(color: Colors.black54)),
          const SizedBox(height: 12),
          TextButton(onPressed: onRetry, child: const Text("Refresh")),
        ],
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorState({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.redAccent),
            const SizedBox(height: 12),
            Text(message,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.black54)),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: onRetry, child: const Text("Retry")),
          ],
        ),
      ),
    );
  }
}
