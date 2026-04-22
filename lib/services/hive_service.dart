import 'package:hive/hive.dart';
import '../models/user_model.dart';

class HiveService {
  static const boxName = "users";

  Future<void> saveUser(UserModel user) async {
    final box = await Hive.openBox<UserModel>(boxName);
    await box.put(user.username, user);
  }

  Future<UserModel?> getUser(String username) async {
    final box = await Hive.openBox<UserModel>(boxName);
    return box.get(username);
  }
}