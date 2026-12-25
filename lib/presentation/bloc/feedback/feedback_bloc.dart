import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecase/submit_feedback.dart';
import 'feedback_event.dart';
import 'feedback_state.dart';

class FeedbackBloc extends Bloc<FeedbackEvent, FeedbackState> {
  final SubmitFeedback submitFeedback;

  FeedbackBloc({required this.submitFeedback}) : super(FeedbackInitial()) {
    on<SubmitFeedbackEvent>(_onSubmitFeedback);
  }

  Future<void> _onSubmitFeedback(
    SubmitFeedbackEvent event,
    Emitter<FeedbackState> emit,
  ) async {
    emit(FeedbackSubmitting());
    try {
      await submitFeedback(event.feedback);
      emit(FeedbackSubmittedSuccess());
    } catch (e) {
      emit(const FeedbackError('Failed to submit feedback'));
    }
  }
}
