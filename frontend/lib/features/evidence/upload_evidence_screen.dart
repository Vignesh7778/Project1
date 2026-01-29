import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class UploadEvidenceScreen extends ConsumerStatefulWidget {
  final String caseId;
  const UploadEvidenceScreen({super.key, required this.caseId});

  @override
  ConsumerState<UploadEvidenceScreen> createState() => _UploadEvidenceScreenState();
}

class _UploadEvidenceScreenState extends ConsumerState<UploadEvidenceScreen> {
  String? _fileName;
  String? _filePath;
  bool _isUploading = false;

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles();
    if (result != null) {
      setState(() {
        _fileName = result.files.single.name;
        _filePath = result.files.single.path;
      });
    }
  }

  Future<void> _upload() async {
    if (_filePath == null) return;
    
    setState(() => _isUploading = true);
    // Simulate upload
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _isUploading = false);

    if (mounted) {
       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Evidence Uploaded Successfully")));
       context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Upload Evidence - Case #${widget.caseId}")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   Icon(Icons.cloud_upload, size: 48, color: Theme.of(context).colorScheme.primary),
                   const SizedBox(height: 16),
                   Text(_fileName ?? "Tap to select file"),
                   const SizedBox(height: 8),
                   ElevatedButton(
                     onPressed: _pickFile,
                     child: const Text("Choose File"),
                   )
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: FilledButton.icon(
                onPressed: (_fileName != null && !_isUploading) ? _upload : null,
                icon: const Icon(Icons.upload),
                label: _isUploading ? const CircularProgressIndicator() : const Text("UPLOAD EVIDENCE"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
