class ReportModel {
  final String? id;
  final String title;
  final String description;
  final String imagePath;
  final double latitude;
  final double longitude;
  final bool isCompleted;
  final String? completionNote;
  final String? completionImagePath;

  ReportModel({
    this.id,
    required this.title,
    required this.description,
    required this.imagePath,
    required this.latitude,
    required this.longitude,
    this.isCompleted = false,
    this.completionNote,
    this.completionImagePath,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'imagePath': imagePath,
      'latitude': latitude,
      'longitude': longitude,
      'isCompleted': isCompleted,
      'completionNote': completionNote,
      'completionImagePath': completionImagePath,
    };
  }

  factory ReportModel.fromMap(Map<String, dynamic> map, String id) {
    return ReportModel(
      id: id,
      title: map['title'],
      description: map['description'],
      imagePath: map['imagePath'],
      latitude: map['latitude'],
      longitude: map['longitude'],
      isCompleted: map['isCompleted'] ?? false,
      completionNote: map['completionNote'],
      completionImagePath: map['completionImagePath'],
    );
  }
}