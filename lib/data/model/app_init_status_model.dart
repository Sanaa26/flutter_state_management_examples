import '../../domain/entities/app_init_status.dart';

class AppInitStatusModel extends AppInitStatus {
  const AppInitStatusModel({
    required super.isInitialized,
    required super.appVersion,
    required super.activePattern,
  });

  factory AppInitStatusModel.fromJson(Map<String, dynamic> json) {
    return AppInitStatusModel(
      isInitialized: json['isInitialized'] ?? false,
      appVersion: json['appVersion'] ?? '1.0.0',
      activePattern: json['activePattern'] ?? 'BLoC',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'isInitialized': isInitialized,
      'appVersion': appVersion,
      'activePattern': activePattern,
    };
  }
}
