import 'package:json_annotation/json_annotation.dart';

// Menghubungkan file ini dengan berkas hasil generasi build_runner (experience.g.dart)
part 'experience.g.dart';

/// Model data pengalaman portofolio yang disinkronkan dengan ExperienceSerializer
/// pada backend Django REST Framework.
@JsonSerializable(fieldRename: FieldRename.snake)
class Experience {
  const Experience({
    this.id,
    required this.title,
    this.jobTitle = '',
    this.category = 'full-time',
    this.thumbnail = '',
    this.summary = '',
    this.content = '',
    this.startedAt,
    this.endedAt,
    this.isOngoing = false,
  });

  /// Factory constructor untuk melakukan deserialisasi JSON dari response DRF
  /// menjadi objek Dart [Experience].
  factory Experience.fromJson(Map<String, dynamic> json) =>
      _$ExperienceFromJson(json);

  // Mengecualikan id, startedAt, dan isOngoing saat POST karena ditetapkan otomatis oleh server
  @JsonKey(includeToJson: false)
  final String? id;

  final String title;

  @JsonKey(defaultValue: '')
  final String jobTitle;

  @JsonKey(defaultValue: 'full-time')
  final String category;

  @JsonKey(defaultValue: '')
  final String thumbnail;

  @JsonKey(defaultValue: '')
  final String summary;

  @JsonKey(defaultValue: '')
  final String content;

  @JsonKey(includeToJson: false)
  final String? startedAt;

  final String? endedAt;

  @JsonKey(includeToJson: false, defaultValue: false)
  final bool isOngoing;

  /// Mengonversi objek [Experience] menjadi Map JSON untuk payload HTTP POST.
  Map<String, dynamic> toJson() => _$ExperienceToJson(this);
}
