import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import '../models/report_model.dart';
import '../services/db_helper.dart';
import 'add_report_screen.dart';

class EditReportScreen extends ConsumerStatefulWidget {
  final ReportModel report;
  const EditReportScreen({super.key, required this.report});

  @override
  ConsumerState<EditReportScreen> createState() => _EditReportScreenState();
}

class _EditReportScreenState extends ConsumerState<EditReportScreen> {
  final _noteController = TextEditingController();
  File? _completionImage;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      setState(() {
        _completionImage = File(image.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Selesaikan Laporan')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _noteController,
              decoration: const InputDecoration(labelText: 'Catatan Penyelesaian'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _pickImage,
              child: const Text('Foto Hasil Pekerjaan'),
            ),
            const SizedBox(height: 10),
            if (_completionImage != null)
              Image.file(_completionImage!, height: 200, fit: BoxFit.cover),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await ref.read(dbHelperProvider).updateReport(
                  widget.report.id!,
                  {
                    'isCompleted': true,
                    'completionNote': _noteController.text,
                    'completionImagePath': _completionImage?.path,
                  },
                );
                if (context.mounted) Navigator.pop(context);
              },
              child: const Text('Simpan & Selesai'),
            ),
          ],
        ),
      ),
    );
  }
}