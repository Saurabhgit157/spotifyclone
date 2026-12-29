import '../../../domain/entities/auth/user.dart';

class UserModel {
  String? userId;
  String? fullName;
  String? email;

  UserModel({
    this.userId,
    this.fullName,
    this.email,
  });

  UserModel.fromJson(Map<String, dynamic> data) {
    fullName = data['name'];
    email = data['email'];
  }
}

extension UserModelX on UserModel {
  UserEntity toEntity() {
    return UserEntity(
      userId: userId,
      email: email,
      fullName: fullName,
    );
  }
}
