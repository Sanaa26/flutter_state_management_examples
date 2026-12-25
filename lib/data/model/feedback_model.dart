import '../../domain/entities/feedback_item.dart';

class FeedbackModel extends FeedbackItem {
  const FeedbackModel({
    required super.id,
    required super.rating,
    required super.comments,
    required super.createdAt,
  });

  factory FeedbackModel.fromJson(Map<String, dynamic> json) {
    return FeedbackModel(
      id: json['id'] ?? '',
      rating: json['rating'] ?? 5,
      comments: json['comments'] ?? '',
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'rating': rating,
      'comments': comments,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory FeedbackModel.fromEntity(FeedbackItem entity) {
    return FeedbackModel(
      id: entity.id,
      rating: entity.rating,
      comments: entity.comments,
      createdAt: entity.createdAt,
    );
  }
}
