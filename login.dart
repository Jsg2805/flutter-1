import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          decoration: InputDecoration(
            filled: true,
            labelText: 'Username',
          ),
          controller: _usernameController,
        ),
        // spacer
        const SizedBox(height: 12.0),
        // [Password]
        TextField(
          decoration: InputDecoration(
            filled: true,
            labelText: 'Password',
          ),
          obscureText: true,
          controller: _passwordController,
        ),
        OverflowBar(
          alignment: MainAxisAlignment.end,
          // TODO: Add a beveled rectangular border to CANCEL (103)
          children: <Widget>[
            // TODO: Add buttons (101)
            TextButton(
              child: const Text('CANCEL'),
              onPressed: () {
                _usernameController.clear();
                _passwordController.clear();
              },
            ),
            // TODO: Add an elevation to NEXT (103)
            // TODO: Add a beveled rectangular border to NEXT (103)
            ElevatedButton(
              child: const Text('NEXT'),
              onPressed: () {
                Navigator.pop(context);
                // TODO: Show the next page (101)
              },
            ),
          ],
        ),
      ],
    );
  }
}
