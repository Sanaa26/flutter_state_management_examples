import '../entities/contact_info.dart';
import '../repositories/contact_repository.dart';

class GetContactInfo {
  final ContactRepository repository;

  GetContactInfo(this.repository);

  Future<ContactInfo> call() async {
    return await repository.getContactInfo();
  }
}
