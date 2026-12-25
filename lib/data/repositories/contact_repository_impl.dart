import '../../domain/entities/contact_info.dart';
import '../../domain/repositories/contact_repository.dart';
import '../datasourace/contact_local_data_source.dart';

class ContactRepositoryImpl implements ContactRepository {
  final ContactLocalDataSource localDataSource;

  ContactRepositoryImpl({required this.localDataSource});

  @override
  Future<ContactInfo> getContactInfo() async {
    return await localDataSource.getContactInfo();
  }
}
