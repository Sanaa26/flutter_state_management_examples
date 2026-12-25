import '../model/feedback_model.dart';

class FeedbackLocalDataSource {
  final List<FeedbackModel> _database = [];

  Future<void> saveFeedback(FeedbackModel feedback) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _database.add(feedback);
  }

  Future<List<FeedbackModel>> getFeedbacks() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List.from(_database);
  }
}
