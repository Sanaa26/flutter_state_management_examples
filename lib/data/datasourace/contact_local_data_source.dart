import '../model/contact_info_model.dart';

class ContactLocalDataSource {
  Future<ContactInfoModel> getContactInfo() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return const ContactInfoModel(
      email: 'support@statemanagementlab.com',
      phone: '+1 (800) 555-LABS',
      headquarters: '100 Innovation Way, Tech Park, CA',
    );
  }
}
