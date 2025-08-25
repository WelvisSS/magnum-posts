import 'package:flutter/material.dart';

import '../../widgets/auth/sign_in_form.dart';

class SignIn extends StatefulWidget {
  const SignIn({Key? key}) : super(key: key);

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: const [
          Padding(
            padding: EdgeInsets.all(20.0),
            child: Image(
              height: 200,
              width: 200,
              image: AssetImage("assets/logo-magnum.png"),
            ),
          ),
          Center(
            child: Text(
              "Entrar",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 10),
          LoginForm(),
        ],
      ),
    );
  }
}
