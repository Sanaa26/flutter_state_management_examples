import 'package:equatable/equatable.dart';

class FeedbackItem extends Equatable {
  final String id;
  final int rating;
  final String comments;
  final DateTime createdAt;

  const FeedbackItem({
    required this.id,
    required this.rating,
    required this.comments,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, rating, comments, createdAt];
}
