import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:intl/intl.dart';
import 'package:nawiriapp/features/documents/presentation/document_upload.dart';
import 'package:nawiriapp/features/stepper/loan_journey.dart';
import 'package:nawiriapp/features/workflow/detail/provider/detail_provider.dart';
import 'package:nawiriapp/features/workflow/documents/utils/image_viewer_screen.dart';
import 'package:nawiriapp/features/workflow/documents/utils/pdf_viewer_screen.dart';
import 'package:nawiriapp/features/workflow/detail/models/application_detail.dart';
import 'package:nawiriapp/helpers/build_input_decoration.dart';
import 'package:provider/provider.dart';

import '../../../../core/themes/app_theme.dart';

class ApplicationDetailScreen extends StatefulWidget {
  final ApplicationDetail application;
  final LoanJourney journey;

  final Future<void> Function(int applicationId, String? comment) onApprove;
  final Future<void> Function(int applicationId, String reason) onDecline;
  final Future<void> Function(int applicationId, String reason) onReturn;

  const ApplicationDetailScreen({
    super.key,
    required this.application,
    required this.onApprove,
    required this.onDecline,
    required this.journey,
    required this.onReturn,
  });

  @override
  State<ApplicationDetailScreen> createState() =>
      _ApplicationDetailScreenState();
}

class _ApplicationDetailScreenState extends State<ApplicationDetailScreen> {
  bool _submitting = false;
  static final _currency =
      NumberFormat.currency(locale: 'en_KE', symbol: 'KES ', decimalDigits: 0);
  static final _dateFmt = DateFormat('dd MMM yyyy, HH:mm');

  Future<void> _handleDecline() async {
    final reason = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => const _DeclineReasonSheet(),
    );
    if (reason == null || reason.trim().isEmpty) return;

    setState(() => _submitting = true);
    try {
      await widget.onDecline(widget.application.applicationId, reason.trim());
      if (mounted) Navigator.pop(context, true);


    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Decline failed: $e")));
      }

    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _handleApprove() async {
    final reason = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => const _ApproveReasonSheet(),
    );
    if (reason == null || reason.trim().isEmpty) return;
    setState(() => _submitting = true);
    try {
      await widget.onApprove(widget.application.applicationId, reason.trim());
      if (mounted) Navigator.pop(context, true);


    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Approval failed: $e")));
      }

    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _handleReturn() async {
    final reason = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => const _ReturnReasonSheet(),
    );
    if (reason == null || reason.trim().isEmpty) return;
    setState(() => _submitting = true);
    try {
      await widget.onReturn(widget.application.applicationId, reason.trim());
      if (mounted) Navigator.pop(context, true);


    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Return failed: $e")));
      }

    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final app = widget.application;
    final documents = context.watch<DetailProvider>().loanDocuments;
    final hasFinalApproval = app.cbsApplicationNumber.isNotEmpty && app.workflowReference.isNotEmpty;
    final hasRejection = app.status.trim().toUpperCase() == 'REJECTED';
    final showApprovalButtons = widget.journey == LoanJourney.details && !hasFinalApproval && !hasRejection;

      return Scaffold(
        backgroundColor: const Color(0xFFF6F7FB),
        appBar: AppBar(
          title: Text(app.referenceNumber),
          backgroundColor: AppTheme.primaryColor,
          elevation: 0,
        ),
        body: Stack(
          children: [
            ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border:
                    Border.all(color: AppTheme.primaryColor.withOpacity(0.2)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(app.status,
                            style: TextStyle(
                                color: AppTheme.primaryColor,
                                fontSize: 11,
                                fontWeight: FontWeight.w700)),
                      ),
                      const SizedBox(width: 10),
                      if (app.statusMessage.isNotEmpty)
                        Expanded(
                          child: Text(app.statusMessage,
                              style: const TextStyle(
                                  fontSize: 12.5, color: Colors.black54),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis),
                        ),
                    ],
                  ),
                ),
                _SectionCard(
                  title: "Customer",
                  children: [
                    _InfoRow("Name", app.customerName),
                    _InfoRow("Customer #", app.customerNumber),
                    if (app.idNumber.isNotEmpty)
                      _InfoRow("ID Number", app.idNumber),
                    if (app.mobileNumber.isNotEmpty)
                      _InfoRow("Mobile", app.mobileNumber),
                  ],
                ),
                const SizedBox(height: 12),
                _SectionCard(
                  title: "Loan Details",
                  children: [
                    _InfoRow("Product", app.productName),
                    _InfoRow("Amount", _currency.format(app.loanAmount)),
                    _InfoRow("Repayment Period", "${app.repaymentPeriod} months"),
                    _InfoRow("Interest Rate", "${app.interestRate}%"),
                    if (app.loanAccountNumber != null)
                      _InfoRow("Loan Account #", app.loanAccountNumber!),
                    _InfoRow("Submitted", _dateFmt.format(app.createdDate)),
                    _InfoRow(
                        "Last Updated", _dateFmt.format(app.lastUpdatedDate)),
                  ],
                ),
                if (documents.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  _SectionCard(
                    title: "Supporting Documents",
                    children: documents
                        .map((d) => ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.description_outlined,
                          color: AppTheme.primaryColor),
                      title: Text(
                          d.documentDescription.isNotEmpty
                              ? d.documentDescription
                              : d.documentType,
                          style: const TextStyle(fontSize: 13.5)),
                      subtitle: Text(d.status,
                          style: const TextStyle(
                              fontSize: 11, color: Colors.black45)),
                      trailing: const Icon(Icons.open_in_new,
                          size: 18, color: Colors.black38),
                      onTap: () {
                        if (d.binaryDocument.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Document is not available.'),
                            ),
                          );
                          return;
                        }

                        final extension = d.documentExtension
                            .toLowerCase()
                            .replaceAll('.', '');

                        if (extension == 'pdf') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PdfViewerScreen(
                                title: d.documentDescription.isNotEmpty
                                    ? d.documentDescription
                                    : 'Document',
                                base64Document: d.binaryDocument,
                              ),
                            ),
                          );
                        } else if (['jpg', 'jpeg', 'png']
                            .contains(extension)) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ImageViewerScreen(
                                title: d.documentDescription.isNotEmpty
                                    ? d.documentDescription
                                    : 'Document',
                                base64Document: d.binaryDocument,
                              ),
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                  'Unsupported document type: ${d.documentExtension}'),
                            ),
                          );
                        }
                      },
                    ))
                        .toList(),
                  ),
                ],
                if (app.timeline.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  _SectionCard(
                    title: "Review History",
                    children: app.timeline
                        .map((c) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            children: [
                              Text(c.actionByName,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13)),
                              Text(c.action,
                                  style: const TextStyle(
                                      fontSize: 11,
                                      color: Colors.black45)),
                            ],
                          ),
                          if (c.remarks.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            Text(c.remarks,
                                style: const TextStyle(
                                    fontSize: 13, color: Colors.black87)),
                          ],
                          const SizedBox(height: 2),
                          Text(_dateFmt.format(c.actionDate),
                              style: const TextStyle(
                                  fontSize: 11, color: Colors.black38)),
                        ],
                      ),
                    ))
                        .toList(),
                  ),
                ],
                const SizedBox(height: 12),
                _SectionCard(
                  title: "System References",
                  children: [
                    _InfoRow("CBS Application #", app.cbsApplicationNumber),
                    _InfoRow("Workflow Ref", app.workflowReference),
                  ],
                ),
              ],
            ),
            if (_submitting)
              Container(
                color: Colors.black26,
                child: const Center(child: CircularProgressIndicator()),
              ),
          ],
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: showApprovalButtons
                ? Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _submitting ? null : _handleDecline,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFE5484D),
                      side: const BorderSide(
                        color: Color(0xFFE5484D),
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text("Decline"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _submitting ? null : _handleApprove,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00A389),
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text("Approve"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _submitting ? null : _handleReturn,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF67C30),
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text("Return To Originator"),
                  ),
                ),
              ],
            )
                : widget.journey == LoanJourney.document
                ? SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _handleAddDocument(app.applicationId ,context ,widget.journey),
                icon: const Icon(Icons.upload_file),
                label: const Text("Add Document"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            )
                : const SizedBox.shrink(),
          ),
        ),
      );
    }
  }

  void _handleAddDocument(int applicationId ,BuildContext context , LoanJourney journey){
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DocumentUpload(
           applicationId: applicationId,
            journey: journey),
      ),
    );
  }

class _DeclineReasonSheet extends StatefulWidget {
  const _DeclineReasonSheet();

  @override
  State<_DeclineReasonSheet> createState() => _DeclineReasonSheetState();
}

class _DeclineReasonSheetState extends State<_DeclineReasonSheet> {
  final _controller = TextEditingController();
  String? _error;
  static const _minLength = 10;

  void _submit() {
    final text = _controller.text.trim();
    if (text.length < _minLength) {
      setState(() => _error =
          "Please provide at least $_minLength characters explaining the reason.");
      return;
    }
    Navigator.pop(context, text);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
                color: Colors.black12, borderRadius: BorderRadius.circular(4)),
            alignment: Alignment.center,
          ),
          const Text("Reason for decline",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          const Text(
            "This will be recorded against the application and visible in its review history.",
            style: TextStyle(fontSize: 12.5, color: Colors.black54),
          ),
          const SizedBox(height: 16),
          FormBuilderTextField(
            controller: _controller,
            cursorColor: Colors.black,
            maxLines: 4,
            style: const TextStyle(color: Colors.black),
            textAlign: TextAlign.start,
            name: 'reason',
            maxLength: 500,
            autofocus: true,
            inputFormatters: [
              FilteringTextInputFormatter.allow(
                RegExp(r'[a-zA-Z0-9 ]'),
              ),
            ],
            decoration: buildInputDecoration(
              context,
              inputLabel: "",
              inputHint: '',
              backgroundColor:
              const Color.fromRGBO(253, 253, 255, 1),
              borderColor:
              const Color.fromRGBO(0, 0, 235, 0.11),
            ).copyWith(errorText: _error),
            onChanged: (_) {
              if (_error != null) setState(() => _error = null);
            },
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE5484D),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("Confirm decline"),
            ),
          ),
        ],
      ),
    );
  }
}

class _ApproveReasonSheet extends StatefulWidget {
  const _ApproveReasonSheet();

  @override
  State<_ApproveReasonSheet> createState() => _ApproveReasonSheetState();
}

class _ReturnReasonSheet extends StatefulWidget {
  const _ReturnReasonSheet();

  @override
  State<_ReturnReasonSheet> createState() => _ReturnReasonSheetState();
}

class _ReturnReasonSheetState extends State<_ReturnReasonSheet> {
  final _controller = TextEditingController();
  String? _error;
  static const _minLength = 10;

  void _submit() {
    final text = _controller.text.trim();
    if (text.length < _minLength) {
      setState(() => _error =
      "Please provide at least $_minLength characters explaining the reason.");
      return;
    }
    Navigator.pop(context, text);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
                color: Colors.black12, borderRadius: BorderRadius.circular(4)),
            alignment: Alignment.center,
          ),
          const Text("Reason for Return",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          const Text(
            "This will be recorded against the application and visible in its review history.",
            style: TextStyle(fontSize: 12.5, color: Colors.black54),
          ),
          const SizedBox(height: 16),
          FormBuilderTextField(
            controller: _controller,
            cursorColor: Colors.black,
            maxLines: 4,
            style: const TextStyle(color: Colors.black),
            textAlign: TextAlign.start,
            name: 'reason',
            maxLength: 500,
            autofocus: true,
            inputFormatters: [
              FilteringTextInputFormatter.allow(
                RegExp(r'[a-zA-Z0-9 ]'),
              ),
            ],
            decoration: buildInputDecoration(
              context,
              inputLabel: "",
              inputHint: '',
              backgroundColor:
              const Color.fromRGBO(253, 253, 255, 1),
              borderColor:
              const Color.fromRGBO(0, 0, 235, 0.11),
            ).copyWith(errorText: _error),
            onChanged: (_) {
              if (_error != null) setState(() => _error = null);
            },
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("Confirm return to Originator"),
            ),
          ),
        ],
      ),
    );
  }
}

class _ApproveReasonSheetState extends State<_ApproveReasonSheet> {
  final _controller = TextEditingController();
  String? _error;
  static const _minLength = 10;

  void _submit() {
    final text = _controller.text.trim();
    if (text.length < _minLength) {
      setState(() => _error =
      "Please provide at least $_minLength characters explaining the reason.");
      return;
    }
    Navigator.pop(context, text);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
                color: Colors.black12, borderRadius: BorderRadius.circular(4)),
            alignment: Alignment.center,
          ),
          const Text("Reason for Approval",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          const Text(
            "This will be recorded against the application and visible in its review history.",
            style: TextStyle(fontSize: 12.5, color: Colors.black54),
          ),
          const SizedBox(height: 16),
          FormBuilderTextField(
            controller: _controller,
            cursorColor: Colors.black,
            maxLines: 4,
            style: const TextStyle(color: Colors.black),
            textAlign: TextAlign.start,
            name: 'reason',
            maxLength: 500,
            autofocus: true,
            inputFormatters: [
              FilteringTextInputFormatter.allow(
                RegExp(r'[a-zA-Z0-9 ]'),
              ),
            ],
            decoration: buildInputDecoration(
              context,
              inputLabel: "",
              inputHint: '',
              backgroundColor:
              const Color.fromRGBO(253, 253, 255, 1),
              borderColor:
              const Color.fromRGBO(0, 0, 235, 0.11),
            ).copyWith(errorText: _error),
            onChanged: (_) {
              if (_error != null) setState(() => _error = null);
            },
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("Confirm approval"),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SectionCard({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A1A2E))),
          const SizedBox(height: 10),
          ...children,
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
              width: 110,
              child: Text(label,
                  style:
                      const TextStyle(fontSize: 12.5, color: Colors.black45))),
          Expanded(
            child: Text(value,
                style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1A1A2E))),
          ),
        ],
      ),
    );
  }
}
