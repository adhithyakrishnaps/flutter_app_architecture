import 'package:hive/hive.dart';

part 'user_model.g.dart';

@HiveType(typeId: 0)
class UserModel {
  @HiveField(0)
  String name;

  @HiveField(1)
  String email;

  @HiveField(2)
  String phone;

  @HiveField(3)
  String username;

  @HiveField(4)
  String password;

  UserModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.username,
    required this.password,
  });
}