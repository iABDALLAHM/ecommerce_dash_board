import 'package:ecommerce_dash_board/features/manage_admins/domain/repositories/entities/admin_entity/admin_entity.dart';

class AdminModel {
  final String name;
  final String email;
  final String uId;
  final String userImage;
  final String role;

  AdminModel({
    required this.name,
    required this.email,
    required this.uId,
    required this.userImage,
    required this.role,
  });

  factory AdminModel.fromJson(Map<String, dynamic> json) {
    return AdminModel(
      name: json["name"],
      email: json["email"],
      uId: json["uId"],
      userImage: json["userImage"],
      role: json["role"],
    );
  }

  factory AdminModel.fromEntity({required AdminEntity adminEntity}) {
    return AdminModel(
      role: adminEntity.role,
      name: adminEntity.name,
      email: adminEntity.email,
      uId: adminEntity.uId,
      userImage: adminEntity.userImage,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "name": name,
      "email": email,
      "uId": uId,
      "userImage": userImage,
      "role": role,
    };
  }

  AdminEntity toEntity() {
    return AdminEntity(
      name: name,
      email: email,
      uId: uId,
      userImage: userImage,
      role: role,
    );
  }
}
