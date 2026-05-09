import 'package:shose_store/domain/auth/entities/user.dart';

class UserDto extends User {
 const UserDto({required super.fullName, required super.email});
  factory UserDto.fromJson(Map<String, dynamic> json) {
    return UserDto(
      fullName: json['full_name'],
      email: json['email'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'full_name': fullName,
      'email': email,
    };
  }
}
