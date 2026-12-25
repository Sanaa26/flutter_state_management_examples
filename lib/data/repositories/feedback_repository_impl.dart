import '../../domain/entities/feedback_item.dart';
import '../../domain/repositories/feedback_repository.dart';
import '../datasourace/feedback_local_data_source.dart';
import '../model/feedback_model.dart';

class FeedbackRepositoryImpl implements FeedbackRepository {
  final FeedbackLocalDataSource localDataSource;

  FeedbackRepositoryImpl({required this.localDataSource});

  @override
  Future<void> submitFeedback(FeedbackItem feedback) async {
    final model = FeedbackModel.fromEntity(feedback);
    await localDataSource.saveFeedback(model);
  }

  @override
  Future<List<FeedbackItem>> getFeedbacks() async {
    return await localDataSource.getFeedbacks();
  }
}
