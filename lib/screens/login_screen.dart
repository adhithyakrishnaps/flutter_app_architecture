import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'home_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatelessWidget {
  final username = TextEditingController();
  final password = TextEditingController();

  void login(BuildContext context) async {
    bool success = await AuthService().login(username.text, password.text);

    if (success) {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => HomeScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Column(
        children: [
          TextField(controller: username),
          TextField(controller: password),
          ElevatedButton(onPressed: () => login(context), child: Text("Login")),
          TextButton(
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => RegisterScreen()));
            },
            child: Text("Register"),
          )
        ],
      ),
    );
  }
}