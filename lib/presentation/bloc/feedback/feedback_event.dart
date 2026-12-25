import 'package:equatable/equatable.dart';
import '../../../domain/entities/feedback_item.dart';

abstract class FeedbackEvent extends Equatable {
  const FeedbackEvent();

  @override
  List<Object?> get props => [];
}

class SubmitFeedbackEvent extends FeedbackEvent {
  final FeedbackItem feedback;

  const SubmitFeedbackEvent(this.feedback);

  @override
  List<Object?> get props => [feedback];
}
