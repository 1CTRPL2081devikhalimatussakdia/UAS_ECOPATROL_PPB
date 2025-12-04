import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import '../models/report_model.dart';
import '../services/db_helper.dart';

final dbHelperProvider = Provider((ref) => DBHelper());
final reportFormProvider = StateProvider.autoDispose((ref) => ReportFormState());

class ReportFormState {
  String title = '';
  String description = '';
  String? imagePath;
  double? latitude;
  double? longitude;
}

class AddReportScreen extends ConsumerStatefulWidget {
  const AddReportScreen({super.key});

  @override
  ConsumerState<AddReportScreen> createState() => _AddReportScreenState();
}

class _AddReportScreenState extends ConsumerState<AddReportScreen> {
  final _formKey = GlobalKey<FormState>();
  File? _imageFile;

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: source);
    if (image != null) {
      setState(() {
        _imageFile = File(image.path);
      });
      ref.read(reportFormProvider).imagePath = image.path;
    }
  }

  Future<void> _getCurrentLocation() async {
    var status = await Permission.location.request();
    if (status.isGranted) {
      final position = await Geolocator.getCurrentPosition();
      ref.read(reportFormProvider).latitude = position.latitude;
      ref.read(reportFormProvider).longitude = position.longitude;
    } else {
      // Handle permission denied
    }
  }

  @override
  Widget build(BuildContext context) {
    final formState = ref.watch(reportFormProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Lapor Sampah')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Judul Laporan'),
                onChanged: (val) => formState.title = val,
                validator: (val) => val!.isEmpty ? 'Judul wajib diisi' : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Deskripsi'),
                maxLines: 3,
                onChanged: (val) => formState.description = val,
                validator: (val) => val!.isEmpty ? 'Deskripsi wajib diisi' : null,
              ),
              ElevatedButton(
                onPressed: () => _pickImage(ImageSource.camera),
                child: const Text('Ambil Foto'),
              ),
              const SizedBox(height: 10),
              if (_imageFile != null)
                Image.file(_imageFile!, height: 200, fit: BoxFit.cover),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _getCurrentLocation,
                icon: const Icon(Icons.location_on),
                label: const Text('Tag Lokasi Saat Ini'),
              ),
              const SizedBox(height: 10),
              if (formState.latitude != null)
                Text('Lokasi: ${formState.latitude}, ${formState.longitude}'),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate() &&
                      _imageFile != null &&
                      formState.latitude != null) {
                    final report = ReportModel(
                      title: formState.title,
                      description: formState.description,
                      imagePath: _imageFile!.path,
                      latitude: formState.latitude!,
                      longitude: formState.longitude!,
                      isCompleted: false,
                    );
                    await ref.read(dbHelperProvider).addReport(report);
                    if (context.mounted) Navigator.pop(context);
                  }
                },
                child: const Text('Kirim Laporan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}