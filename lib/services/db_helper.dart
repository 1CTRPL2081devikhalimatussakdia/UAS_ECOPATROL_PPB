import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/report_model.dart';

class DBHelper {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Simpan laporan
  Future<void> addReport(ReportModel report) async {
    await _firestore.collection('reports').add(report.toMap());
  }

  // Ambil semua laporan
  Stream<List<ReportModel>> getAllReports() {
    return _firestore.collection('reports').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return ReportModel.fromMap(doc.data(), doc.id);
      }).toList();
    });
  }

  // Update status laporan
  Future<void> updateReport(String id, Map<String, dynamic> data) async {
    await _firestore.collection('reports').doc(id).update(data);
  }

  // Hapus laporan
  Future<void> deleteReport(String id) async {
    await _firestore.collection('reports').doc(id).delete();
  }
}