import '../entities/contact_info.dart';

abstract class ContactRepository {
  Future<ContactInfo> getContactInfo();
}
