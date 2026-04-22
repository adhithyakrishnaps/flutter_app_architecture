import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/hive_service.dart';
import '../models/user_model.dart';

class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  UserModel? user;

  void load() async {
    String? username = await AuthService().getUsername();
    user = await HiveService().getUser(username!);
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    load();
  }

  @override
  Widget build(BuildContext context) {
    if (user == null) return Scaffold(body: Center(child: CircularProgressIndicator()));

    return Scaffold(
      appBar: AppBar(title: Text("Profile")),
      body: Column(
        children: [
          Text("Name: ${user!.name}"),
          Text("Email: ${user!.email}"),
          Text("Phone: ${user!.phone}"),
          Text("Username: ${user!.username}"),
        ],
      ),
    );
  }
}