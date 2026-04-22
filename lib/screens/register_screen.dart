import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/hive_service.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final name = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final username = TextEditingController();
  final password = TextEditingController();

  void register() async {
    final user = UserModel(
      name: name.text,
      email: email.text,
      phone: phone.text,
      username: username.text,
      password: password.text,
    );

    await HiveService().saveUser(user);

    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (_) => LoginScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Register")),
      body: Column(
        children: [
          TextField(controller: name, decoration: InputDecoration(labelText: "Name")),
          TextField(controller: email, decoration: InputDecoration(labelText: "Email")),
          TextField(controller: phone, decoration: InputDecoration(labelText: "Phone")),
          TextField(controller: username, decoration: InputDecoration(labelText: "Username")),
          TextField(controller: password, decoration: InputDecoration(labelText: "Password")),
          ElevatedButton(onPressed: register, child: Text("Register"))
        ],
      ),
    );
  }
}