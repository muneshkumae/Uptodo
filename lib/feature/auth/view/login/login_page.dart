// ignore_for_file: prefer_final_fields

import 'package:demo/core/utils/routes/routes_name.dart';
import 'package:demo/feature/auth/viewmodal/auth_viewmodal.dart';
import 'package:demo/widget/elevated_button_widget.dart';
import 'package:demo/widget/text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool _obscurePassword = true;
  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> _onLogin() async {
    if (usernameController.text.isEmpty || passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please fill all fields'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    await context.read<AuthViewmodal>().login(
      usernameController.text.trim(),
      passwordController.text.trim(),
    );

    if (context.read<AuthViewmodal>().user != null && mounted) {
      Navigator.pushReplacementNamed(context, RoutesName.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final authViewmodal = Provider.of<AuthViewmodal>(context);
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              'Login',

              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 28),
            if (authViewmodal.errorMessage != null) ...[
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.red),
                ),
                child: Text(
                  authViewmodal.errorMessage!,
                  style: TextStyle(color: Colors.red),
                ),
              ),
              const SizedBox(height: 16),
            ],
            Text(
              'Username',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.normal,
              ),
            ),
            SizedBox(height: 8),
            TextFieldWidget(
              controller: usernameController,
              hintText: 'Enter your Username',
            ),

            SizedBox(height: 20),

            Text("Password"),

            SizedBox(height: 8),
            TextFieldWidget(
              controller: passwordController,
              hintText: '••••••••',
              obscureText: _obscurePassword,
            ),

            SizedBox(height: 28),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: authViewmodal.isLoading ? null : _onLogin,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF6C5ECF),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                child:
                    authViewmodal.isLoading
                        ? SizedBox(
                          height: 22,
                          width: 22,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                        : Text(
                          'Login',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
              ),
            ),
            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(child: Divider(color: Colors.white24, thickness: 1)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    'or',
                    style: TextStyle(color: Colors.white38, fontSize: 13),
                  ),
                ),
                Expanded(child: Divider(color: Colors.white24, thickness: 1)),
              ],
            ),
            SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButtonWidget(
                text: 'Login with Google',
                onPressed: () {},
                backgroundColor: Colors.transparent,
                borderColor: Color(0xFF8875FF),
                icon: Icons.g_mobiledata,
              ),
            ),
            SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButtonWidget(
                text: 'Login with Apple',
                onPressed: () {},
                borderRadius: 6,
                icon: Icons.apple,
                textColor: Colors.white,
                backgroundColor: Colors.transparent,
                borderColor: Color(0xFF8875FF),
              ),
            ),
            SizedBox(height: 28),

            Center(
              child: RichText(
                text: TextSpan(
                  text: "Don't have an account? ",
                  style: TextStyle(color: Colors.white38, fontSize: 13),
                  children: [
                    WidgetSpan(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, RoutesName.register);
                        },
                        child: Text(
                          'Register',
                          style: TextStyle(
                            color: Color(0xFF6C5ECF),
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
