import 'package:json_annotation/json_annotation.dart';

// Menghubungkan file ini dengan berkas hasil generasi build_runner (project.g.dart)
part 'project.g.dart';

String? _idFromJson(Object? value) => value?.toString();

/// Model data proyek portofolio yang disinkronkan dengan API Django REST Framework.
/// Anotasi FieldRename.snake otomatis memetakan field camelCase di Dart
/// (seperti techStack) ke kunci JSON snake_case pada DRF (tech_stack).
@JsonSerializable(fieldRename: FieldRename.snake)
class Project {
  const Project({
    this.id,
    required this.title,
    required this.description,
    required this.techStack,
    required this.projectUrl,
    this.projectImageUrl = '',
  });

  /// Factory constructor untuk melakukan deserialisasi JSON dari response DRF
  /// menjadi objek Dart [Project] melalui helper hasil generasi _$ProjectFromJson.
  factory Project.fromJson(Map<String, dynamic> json) =>
      _$ProjectFromJson(json);

  // Mengecualikan id saat serialisasi body POST karena ID dibuat otomatis oleh server Django.
  // Konversi toString() agar aman menerima ID bertipe int (BigAutoField) maupun String (UUID).
  @JsonKey(includeToJson: false, fromJson: _idFromJson)
  final String? id;

  final String title;

  @JsonKey(defaultValue: '')
  final String description;

  @JsonKey(defaultValue: '')
  final String techStack;

  @JsonKey(defaultValue: '')
  final String projectUrl;

  // Menggunakan string kosong sebagai default agar deserialisasi aman bila null atau tidak dikirim
  @JsonKey(defaultValue: '')
  final String projectImageUrl;

  /// Mengonversi objek [Project] menjadi Map JSON untuk dikirim sebagai payload HTTP POST.
  Map<String, dynamic> toJson() => _$ProjectToJson(this);
}
