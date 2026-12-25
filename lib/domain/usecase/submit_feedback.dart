import '../entities/feedback_item.dart';
import '../repositories/feedback_repository.dart';

class SubmitFeedback {
  final FeedbackRepository repository;

  SubmitFeedback(this.repository);

  Future<void> call(FeedbackItem feedback) async {
    await repository.submitFeedback(feedback);
  }
}
