import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecase/get_contact_info.dart';
import 'contact_event.dart';
import 'contact_state.dart';

class ContactBloc extends Bloc<ContactEvent, ContactState> {
  final GetContactInfo getContactInfo;

  ContactBloc({required this.getContactInfo}) : super(ContactInitial()) {
    on<LoadContactInfoEvent>(_onLoadContactInfo);
  }

  Future<void> _onLoadContactInfo(
    LoadContactInfoEvent event,
    Emitter<ContactState> emit,
  ) async {
    emit(ContactLoading());
    try {
      final info = await getContactInfo();
      emit(ContactLoaded(info));
    } catch (e) {
      emit(const ContactError('Failed to load contact information'));
    }
  }
}
