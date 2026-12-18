import 'package:equatable/equatable.dart';

class CustomerDetails extends Equatable {
  const CustomerDetails({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.address,
  });

  final String fullName;
  final String email;
  final String phone;
  final String address;

  @override
  List<Object?> get props => [fullName, email, phone, address];
}
