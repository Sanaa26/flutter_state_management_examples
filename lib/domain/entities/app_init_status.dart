import 'package:equatable/equatable.dart';

class AppInitStatus extends Equatable {
  final bool isInitialized;
  final String appVersion;
  final String activePattern;

  const AppInitStatus({
    required this.isInitialized,
    required this.appVersion,
    required this.activePattern,
  });

  @override
  List<Object?> get props => [isInitialized, appVersion, activePattern];
}
