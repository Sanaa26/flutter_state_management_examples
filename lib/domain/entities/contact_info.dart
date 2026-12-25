import 'package:equatable/equatable.dart';

class ContactInfo extends Equatable {
  final String email;
  final String phone;
  final String headquarters;

  const ContactInfo({
    required this.email,
    required this.phone,
    required this.headquarters,
  });

  @override
  List<Object?> get props => [email, phone, headquarters];
}
