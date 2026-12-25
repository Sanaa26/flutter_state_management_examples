import '../../domain/entities/contact_info.dart';

class ContactInfoModel extends ContactInfo {
  const ContactInfoModel({
    required super.email,
    required super.phone,
    required super.headquarters,
  });

  factory ContactInfoModel.fromJson(Map<String, dynamic> json) {
    return ContactInfoModel(
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      headquarters: json['headquarters'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'phone': phone,
      'headquarters': headquarters,
    };
  }
}
