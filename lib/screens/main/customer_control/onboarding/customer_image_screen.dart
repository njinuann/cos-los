import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:nawiriapp/screens/main/customer_control/customer_creation.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/helpers/widget_helpers.dart';

import 'data.dart'; // AppColors

// ───────────── service ─────────────
class ImageUploadService {
  static const _url = 'https://your-api.example.com/api/customer-images';

  /// Sends both images as multipart/form-data. Throws on failure.
  static Future<String> upload({
    required XFile passport,
    required XFile idPhoto,
  }) async {
    final req = http.MultipartRequest('POST', Uri.parse(_url))
      ..files.add(await http.MultipartFile.fromPath('passportPhoto', passport.path))
      ..files.add(await http.MultipartFile.fromPath('idPhoto', idPhoto.path));

    final streamed = await req.send().timeout(const Duration(seconds: 60));
    final body = await streamed.stream.bytesToString();
    if (streamed.statusCode != 200) {
      throw Exception('Upload failed (${streamed.statusCode})');
    }
    return body; // JSON with the stored image ids
  }
}

// ───────────── UI ─────────────
class UserImagesUI extends StatefulWidget {
  const UserImagesUI({super.key});

  @override
  State<UserImagesUI> createState() => UserImagesState();
}

class UserImagesState extends State<UserImagesUI> implements StepFormState{

  @override
  final globalFormKey = GlobalKey<FormBuilderState>();

  static const _maxBytes = 5 * 1024 * 1024; // 5 MB

  /*
  final _picker = ImagePicker();
  final _passportKey = GlobalKey<FormFieldState<XFile>>();
  final _idKey = GlobalKey<FormFieldState<XFile>>();
  final _formKey = GlobalKey<FormState>();
  */

  bool _uploading = false;

  /// Call from the parent's Next/Submit button via a GlobalKey.
  /// Returns the picked files, or null if validation fails.
  /*Map<String, XFile>? validateAndGetValues() {
    if (!(_formKey.currentState?.validate() ?? false)) return null;
    return {
      'passportPhoto': _passportKey.currentState!.value!,
      'idPhoto': _idKey.currentState!.value!,
    };
  }
  */
  /// Validates, then uploads. Returns true on success.
  /// 
  /*
  Future<bool> validateAndUpload() async {
    final files = validateAndGetValues();
    if (files == null) return false;
    setState(() => _uploading = true);
    try {
      await ImageUploadService.upload(
        passport: files['passportPhoto']!,
        idPhoto: files['idPhoto']!,
      );
      return true;
    } catch (_) {
      _showError('Upload failed. Check your connection and try again.');
      return false;
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }
  */
  // ───────────── picking ─────────────
  /*Future<void> _chooseSource(FormFieldState<XFile> field) async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (_) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: const Text('Take a photo'),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Choose from gallery'),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
    if (source == null) return;
    await _pick(field, source);
  }*/
  /*
  Future<void> _pick(FormFieldState<XFile> field, ImageSource source) async {
    try {
      final file = await _picker.pickImage(
        source: source,
        maxWidth: 1280, // downscale to keep uploads small
        imageQuality: 80,
      );
      if (file == null) return; // user cancelled
      if (await file.length() > _maxBytes) {
        _showError('Image is too large. Maximum size is 5 MB.');
        return;
      }
      field.didChange(file);
    } catch (_) {
      _showError(source == ImageSource.camera
          ? 'Could not open the camera. Check app permissions.'
          : 'Could not open the gallery. Check app permissions.');
    }
  }*/

  void _showError(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  // ───────────── build ─────────────
  @override
  Widget build(BuildContext context) {
    return FormBuilder(
      key: globalFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          formImage(
            context,"photo","Customer Passport Photo"
          ),
          /*_imageField(
            fieldKey: _passportKey,
            label: 'Customer Passport Photo',
            helper: 'Clear, front-facing photo with a plain background',
            errorText: 'Please add a customer\'s passport photo',
          ),*/
          const SizedBox(height: 24),
          /*_imageField(
            fieldKey: _idKey,
            label: 'Customer Signature',
            helper: 'The signature',
            errorText: 'Please add the customer\'s Signature',
          ),*/
          formImage(
            context,"signature","Customer Signature"
          ),
          if (_uploading) ...[
            const SizedBox(height: 24),
            const Center(child: CircularProgressIndicator()),
          ],
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  // ───────────── helpers ─────────────
  /*Widget _imageField({
    required GlobalKey<FormFieldState<XFile>> fieldKey,
    required String label,
    required String helper,
    required String errorText,
  }) {
    return FormField<XFile>(
      key: fieldKey,
      validator: (v) => v == null ? errorText : null,
      builder: (field) {
        final file = field.value;
        final hasError = field.hasError;
        final borderColor = hasError
            ? Theme.of(context).colorScheme.error
            : const Color.fromRGBO(0, 0, 235, 0.11);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _label(label, required: true),
            _helper(helper),
            const SizedBox(height: 8),
            InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: _uploading ? null : () => _chooseSource(field),
              child: Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(253, 253, 255, 1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: borderColor, width: 1.0),
                ),
                child: file == null
                    ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.add_a_photo_outlined,
                              size: 36, color: AppColors.textMuted),
                          SizedBox(height: 8),
                          Text('Tap to add photo',
                              style: TextStyle(color: AppColors.textMuted)),
                        ],
                      )
                    : Stack(
                        fit: StackFit.expand,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.file(File(file.path), fit: BoxFit.cover),
                          ),
                          Positioned(
                            top: 6,
                            right: 6,
                            child: Row(
                              children: [
                                _roundButton(Icons.edit_outlined,
                                    () => _chooseSource(field)),
                                const SizedBox(width: 6),
                                _roundButton(Icons.close,
                                    () => field.didChange(null)),
                              ],
                            ),
                          ),
                        ],
                      ),
              ),
            ),
            if (hasError)
              Padding(
                padding: const EdgeInsets.only(top: 6, left: 12),
                child: Text(
                  field.errorText!,
                  style: TextStyle(
                      fontSize: 12, color: Theme.of(context).colorScheme.error),
                ),
              ),
          ],
        );
      },
    );
  }*/

  Widget _roundButton(IconData icon, VoidCallback onTap) {
    return Material(
      color: Colors.black54,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: _uploading ? null : onTap,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Icon(icon, size: 18, color: Colors.white),
        ),
      ),
    );
  }

  Widget _label(String text, {bool required = false}) {
    return Text.rich(
      TextSpan(
        text: text,
        style: const TextStyle(
            fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.navy),
        children: [
          if (required)
            const TextSpan(
                text: ' *', style: TextStyle(color: AppColors.required)),
        ],
      ),
    );
  }

  Widget _helper(String text) => Padding(
        padding: const EdgeInsets.only(top: 3),
        child: Text(text,
            style: const TextStyle(fontSize: 11.5, color: AppColors.textMuted)),
      );
}