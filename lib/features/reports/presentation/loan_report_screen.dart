import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nawiriapp/core/components/custom_button.dart';
import 'package:nawiriapp/core/themes/app_theme.dart';
import 'package:nawiriapp/features/reports/data/report_repository.dart';
import 'package:nawiriapp/features/reports/models/loan_report.dart';
import 'package:nawiriapp/features/reports/models/report_type.dart';
import 'package:nawiriapp/features/reports/provider/report_provider.dart';
import 'package:provider/provider.dart';

class LoanReportsScreen extends StatefulWidget {
  final ReportType reportType;

  const LoanReportsScreen({super.key, required this.reportType});

  @override
  State<LoanReportsScreen> createState() => _LoanReportsScreenState();
}

class _LoanReportsScreenState extends State<LoanReportsScreen> {

  final TextEditingController _searchController = TextEditingController();

  List<LoanReport> _reports = [];
  List<LoanReport> _filteredReports = [];

  bool _loading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();

    _searchController.addListener(_filterReports);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadReports();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String get _title {
    switch (widget.reportType) {
      case ReportType.pending:
        return 'Pending applications';

      case ReportType.approved:
        return 'Approved applications';

      case ReportType.disbursed:
        return 'Disbursed Loans';

      case ReportType.rejected:
        return 'Rejected applications';
    }
  }

  Future<void> _loadReports() async {
    if (!mounted) return;

    setState(() {
      _loading = true;
      _errorMessage = null;
    });

    try {
      final repository = context.read<ReportProvider>();

      late List<LoanReport> reports;

      switch (widget.reportType) {
        case ReportType.pending:
          reports = await repository.getPendingReports();
          break;

        case ReportType.approved:
          reports = await repository.getApprovedReports();
          break;

        case ReportType.disbursed:
          reports = await repository.getDisbursedReports();
          break;

        case ReportType.rejected:
          reports = await repository.getRejectedReports();
          break;
      }

      if (!mounted) return;

      setState(() {
        _reports = reports;
        _filteredReports = reports;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _loading = false;
        _errorMessage = 'Failed to load $_title.';
      });

      debugPrint('Error loading $_title: $e');
    }
  }

  void _filterReports() {
    final query = _searchController.text.trim().toLowerCase();

    if (query.isEmpty) {
      setState(() {
        _filteredReports = _reports;
      });
      return;
    }

    setState(() {
      _filteredReports = _reports.where((report) {
        return report.customerName.toLowerCase().contains(query) ||
            report.customerNumber.toLowerCase().contains(query) ||
            report.referenceNumber.toLowerCase().contains(query) ||
            report.productName.toLowerCase().contains(query) ||
            report.loanAccountNumber.toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: AppTheme.primaryColor,
          elevation: 0,
          title: Text(
              _title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w500,
                color: AppTheme.wvWhite,
                fontSize: 18),
            textAlign: TextAlign.start,
          ),
          // leading: IconButton(
          //     onPressed: () => _handleBack(context),
          //     icon: const Icon(Icons.arrow_back_sharp,
          //         color: AppTheme.wvWhite)),
      //     systemOverlayStyle: const SystemUiOverlayStyle(
      //       statusBarColor: AppTheme.primaryColor,
      //       statusBarIconBrightness: Brightness.dark,
      //     )
      ),

      body: RefreshIndicator(
        onRefresh: _loadReports,
        child: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (_errorMessage != null) {
      return _buildErrorState();
    }

    if (_reports.isEmpty) {
      return _buildEmptyState();
    }

    return Column(
      children: [
        const SizedBox(height: 12),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Search customer, reference or account...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _searchController.text.isNotEmpty
                  ? IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _searchController.clear();
                },
              )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),

        const SizedBox(height: 12),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Text(
                '${_filteredReports.length} loan(s)',
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 8),

        Expanded(
          child: _filteredReports.isEmpty
              ? const Center(
            child: Text('No matching loans found.'),
          )
              : ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: _filteredReports.length,
            separatorBuilder: (_, __) =>
            const SizedBox(height: 10),
            itemBuilder: (context, index) {
              return _buildReportCard(
                _filteredReports[index],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildReportCard(LoanReport report) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    report.customerName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                _buildStatusBadge(report.status),
              ],
            ),

            const SizedBox(height: 6),

            Text(
              report.customerNumber,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 13,
              ),
            ),

            const Divider(height: 24),

            _buildDetailRow(
              'Reference',
              report.referenceNumber,
            ),

            _buildDetailRow(
              'Product',
              report.productName,
            ),

            _buildDetailRow(
              'Loan Amount',
              NumberFormat.currency(
                symbol: 'KES ',
                decimalDigits: 2,
              ).format(report.loanAmount),
            ),

            if (report.loanAccountNumber.isNotEmpty)
              _buildDetailRow(
                'Loan Account',
                report.loanAccountNumber,
              ),

            if (report.createdDate != null)
              _buildDetailRow(
                'Created',
                DateFormat('dd MMM yyyy, HH:mm')
                    .format(report.createdDate!),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 12,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.35,
        ),
        const Icon(
          Icons.description_outlined,
          size: 60,
          color: Colors.grey,
        ),
        const SizedBox(height: 16),
        Center(
          child: Text(
            'No $_title found.',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 8),
        const Center(
          child: Text(
            'Pull down to refresh.',
            style: TextStyle(
              color: Colors.grey,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildErrorState() {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.35,
        ),
        const Icon(
          Icons.error_outline,
          size: 60,
          color: Colors.redAccent,
        ),
        const SizedBox(height: 16),
        Center(
          child: Text(
            _errorMessage!,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 12),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.width * 0.05,
            ),
            child: CustomButton(
              label: 'Retry',
              onPressed: _loadReports,
            ),
          ),
      ],
    );
  }
}
