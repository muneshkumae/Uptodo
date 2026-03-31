// ignore_for_file: sort_child_properties_last

import 'package:demo/core/utils/routes/routes_name.dart';
import 'package:demo/widget/elevated_button_widget.dart';
import 'package:flutter/material.dart';

class LoginMenu extends StatelessWidget {
  const LoginMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent),
      backgroundColor: Colors.black,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            Text(
              'Welcome to UpTodo',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Please login to your account or create new account to continue',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
                fontWeight: FontWeight.normal,
              ),
            ),
            Spacer(),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButtonWidget(
                text: 'LOGIN',
                onPressed: () {
                  Navigator.pushNamed(context, RoutesName.login);
                },
                backgroundColor: Color(0xFF8875FF),
                textColor: Colors.white,
                borderRadius: 4,
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButtonWidget(
                onPressed: () {
                  Navigator.pushNamed(context, RoutesName.register);
                },
                text: 'Create account',
                borderRadius: 4,
                backgroundColor: Colors.transparent,
                textColor: Colors.white,
                borderColor: Color(0xFF8875FF),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
