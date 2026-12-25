import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecase/check_app_init_status.dart';
import 'splash_event.dart';
import 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final CheckAppInitStatus checkAppInitStatus;

  SplashBloc({required this.checkAppInitStatus}) : super(SplashInitial()) {
    on<CheckAppInitEvent>(_onCheckAppInit);
  }

  Future<void> _onCheckAppInit(
    CheckAppInitEvent event,
    Emitter<SplashState> emit,
  ) async {
    emit(SplashLoading());
    try {
      final status = await checkAppInitStatus();
      emit(SplashCompleted(status));
    } catch (e) {
      emit(const SplashError('Failed to initialize app state'));
    }
  }
}
