import 'dart:async';
import 'dart:convert';

import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:nawiriapp/features/documents/model/add_document_request.dart';
import 'package:nawiriapp/features/documents/model/loan_document.dart';
import 'package:nawiriapp/features/documents/provider/document_provider.dart';
import 'package:nawiriapp/features/loans/application/models/application_dropdows.dart';
import 'package:nawiriapp/features/loans/application/models/dropdown_option.dart';
import 'package:nawiriapp/features/loans/application/provider/application_provider.dart';
import 'package:nawiriapp/features/loans/collateral/presentation/collateral_info.dart';
import 'package:nawiriapp/features/loans/summary/presentation/loan_application_summary.dart';
import 'package:nawiriapp/features/stepper/loan_journey.dart';
import 'package:nawiriapp/features/stepper/loan_stepper.dart';
import 'package:nawiriapp/features/stepper/loan_steps.dart';
import 'package:provider/provider.dart';

import '../../../core/components/custom_button.dart';
import '../../../core/themes/app_theme.dart';
import '../../../helpers/build_input_decoration.dart';

class DocumentUpload extends StatefulWidget {
  final LoanJourney journey;
  int? applicationId;
  DocumentUpload({required this.journey,this.applicationId, super.key});

  @override
  State<DocumentUpload> createState() => _DocumentUploadState();
}

class _DocumentUploadState extends State<DocumentUpload> {
  final SingleSelectController<String?> _documentTypeController = SingleSelectController<String?>(null);
  String? _selectedDocType;
  ApplicationDropdowns? dropDownData;

  @override
  void initState() {
    final dropdowns = context.read<ApplicationProvider>().dropdowns;
    dropDownData = dropdowns;
  }

  final List<PlatformFile> _uploadedFiles = [];
  final List<LoanDocument> _documents = [];

  Future<void> _pickFiles() async {
    if (_selectedDocType == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a document type first')),
      );
      return;
    }

    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: [
        'pdf',
      ],
      withData: true,
    );

    if (result == null) return;

    final file = result.files.first;

    const maxFileSize = 5 * 1024 * 1024; // 5 MB

    if (file.size > maxFileSize) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('File size must not exceed 5 MB.'),
        ),
      );

      return;
    }

    setState(() {
      _uploadedFiles.add(file);

      _documents.add(
        LoanDocument(
          documentType: _selectedDocType!,
          documentDescription: file.name,
          documentReference: '',
          issueDate: '',
          receivedDate: DateTime.now().toIso8601String(),
          documentBinaryType: file.extension ?? '',
          documentExtension: file.extension ?? '',
          status: 'A',
          binaryDocument: base64Encode(file.bytes!),
        ),
      );
    });
  }

  void _removeFile(int index) {
    setState(() {
      _uploadedFiles.removeAt(index);
      _documents.removeAt(index);
    });
  }

  void _handleBack(BuildContext context) {
    Navigator.pop(context);
  }

  String _formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  bool _shouldShowButton() {
    return _uploadedFiles.isNotEmpty;
  }

  String _getButtonLabel() {
    return "Proceed";
  }
  Future<void> _handleContinue() async {
    if (widget.journey == LoanJourney.application) {
      final provider = context.read<ApplicationProvider>();

      if (provider.application == null) {
        throw Exception("LoanApplication has not been initialized");
      }

      provider.application!.loanDocuments = _documents;
      if (!mounted) return;

      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (_, animation, __) =>
              LoanApplicationSummary(journey: widget.journey),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
        ),
      );
    } else if (widget.journey == LoanJourney.document) {
      if (widget.applicationId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Application ID is missing.'),
          ),
        );
        return;
      }

      if (_documents.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select a document first.'),
          ),
        );
        return;
      }

      try {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => const Center(
            child: CircularProgressIndicator(),
          ),
        );

        final documentProvider = context.read<DocumentProvider>();

        // Upload each document
        for (final document in _documents) {
          final request = AddDocumentRequest(
            id: 0,
            applicationId: widget.applicationId!,
            documentType: document.documentType,
            documentDescription: document.documentDescription,
            documentReference: document.documentReference,
            issueDate: document.issueDate,
            receivedDate: document.receivedDate,
            documentBinaryType: document.documentBinaryType,
            documentExtension: document.documentExtension,
            status: document.status,
            binaryDocument: document.binaryDocument,
          );

          await documentProvider.addDocument(
            request,
            widget.applicationId!,
          );
        }

        if (!mounted) return;

        // Close loading dialog
        Navigator.of(context).pop();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Document uploaded successfully.'),
          ),
        );

        Navigator.of(context).pop();

      } catch (e) {
        if (!mounted) return;
        Navigator.of(context).pop();

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to upload document: $e'),
          ),
        );
      }
    }
  }

  IconData _iconForExtension(String? ext) {
    switch (ext?.toLowerCase()) {
      case 'pdf':
        return Icons.picture_as_pdf;
      case 'jpg':
      case 'jpeg':
      case 'png':
        return Icons.image;
      default:
        return Icons.insert_drive_file;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: AppTheme.primaryColor,
          elevation: 0,
          title: Text(
            "Document Upload",
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w500,
                color: AppTheme.wvWhite,
                fontSize: 18),
            textAlign: TextAlign.start,
          ),
          leading: IconButton(
              onPressed: () => _handleBack(context),
              icon: const Icon(Icons.arrow_back_sharp,
                  color: AppTheme.wvWhite)),
          systemOverlayStyle: const SystemUiOverlayStyle(
            statusBarColor: AppTheme.primaryColor,
            statusBarIconBrightness: Brightness.dark,
          )),
      body:  GestureDetector(
        child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            LoanStepper(journey:widget.journey,currentStep: LoanStep.documents),

            const Text(
              'Document Type',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 8),
            CustomDropdown.search(
              hintText: "Select Document Type",
              items: dropDownData!.documentTypes
                  .map((e) => e.description)
                  .toList(),
              controller: _documentTypeController,
              decoration: CustomDropdownDecoration(
                closedBorder: Border.all(
                  color: const Color.fromRGBO(0, 0, 235, 0.11),
                  width: 1.0,
                ),
                closedBorderRadius: BorderRadius.circular(8.0),
                headerStyle: const TextStyle(
                  fontWeight: FontWeight.normal,
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please upload document";
                }
                return null;
              },
              onChanged: (value) {
                final documentType = dropDownData!.documentTypes.firstWhere(
                      (e) => e.description == value,
                );

                setState(() {
                  _selectedDocType = documentType.id;
                });
              },
            ),
            const SizedBox(height: 24),

            const Text(
              'Upload Documents',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 8),

            // Upload box
            InkWell(
              onTap: _pickFiles,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.grey.shade400,
                    style: BorderStyle.solid,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey.shade50,
                ),
                child: Column(
                  children: [
                    Icon(Icons.cloud_upload_outlined,
                        size: 36, color: Colors.grey.shade600),
                    const SizedBox(height: 8),
                    Text(
                      'Tap to select files',
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'PDF  — multiple files allowed',
                      style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // List of uploaded files
            if (_uploadedFiles.isNotEmpty) ...[
              Text(
                '${_uploadedFiles.length} file(s) added',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  color: Colors.grey.shade700,
                ),
              ),
              const SizedBox(height: 8),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _uploadedFiles.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final file = _uploadedFiles[index];
                  return Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Row(
                      children: [
                        Icon(_iconForExtension(file.extension),
                            color: Colors.blueGrey),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                file.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600, fontSize: 13),
                              ),
                              Text(
                                _formatFileSize(file.size),
                                style: TextStyle(
                                    color: Colors.grey.shade500, fontSize: 11),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, size: 18),
                          color: Colors.red,
                          onPressed: () => _removeFile(index),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
            const SizedBox(height: 20),
            if (_shouldShowButton())
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: MediaQuery.of(context).size.width * 0.05,
                ),
                child: CustomButton(
                  label: _getButtonLabel(),
                  onPressed: _handleContinue,
                ),
              ),
          ],
        ),
      ),),
    );
  }

}
