import 'package:demo/core/utils/routes/routes_name.dart';
import 'package:demo/feature/auth/viewmodal/auth_viewmodal.dart';
import 'package:demo/widget/elevated_button_widget.dart';
import 'package:demo/widget/text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RegistrationView extends StatefulWidget {
  const RegistrationView({super.key});

  @override
  State<RegistrationView> createState() => RegistrationViewState();
}

class RegistrationViewState extends State<RegistrationView> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _onRegister() async {
    if (usernameController.text.isEmpty ||
        passwordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all fields'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (passwordController.text != confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Passwords do not match'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    await context.read<AuthViewmodal>().register(
      usernameController.text.trim(),
      passwordController.text.trim(),
    );

    if (context.read<AuthViewmodal>().user != null && mounted) {
      Navigator.pushReplacementNamed(context, RoutesName.login);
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
            SizedBox(height: 16),
            Text(
              'Register',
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
              SizedBox(height: 16),
            ],
            Text(
              'Username',
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            SizedBox(height: 8),
            TextFieldWidget(
              controller: usernameController,
              hintText: 'Enter your Username',
            ),

            SizedBox(height: 20),

            Text(
              'Password',
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            SizedBox(height: 8),
            TextFieldWidget(
              controller: passwordController,
              hintText: '••••••••••',
              obscureText: true,
            ),

            SizedBox(height: 20),

            Text(
              'Confirm Password',
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),

            SizedBox(height: 8),
            TextFieldWidget(
              controller: confirmPasswordController,
              hintText: '••••••••••',
              obscureText: true,
            ),

            SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButtonWidget(
                text: 'Register',
                isLoading: authViewmodal.isLoading,
                onPressed: _onRegister,
                borderRadius: 6,
                textColor: Colors.white,
              ),
            ),
            SizedBox(height: 20),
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
                text: 'Register with Google',
                onPressed: () {},
                borderColor: Color(0xFF6C63FF),
                borderRadius: 6,
                icon: Icons.g_mobiledata,
                backgroundColor: Colors.transparent,
              ),
            ),
            SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButtonWidget(
                text: 'Register with Apple',
                onPressed: () {},
                backgroundColor: Colors.transparent,
                borderRadius: 6,
                borderColor: Color(0xFF6C63FF),
                icon: Icons.apple,
              ),
            ),
            SizedBox(height: 28),
            Center(
              child: RichText(
                text: TextSpan(
                  text: 'Already have an account? ',
                  style: TextStyle(color: Colors.white38, fontSize: 13),
                  children: [
                    WidgetSpan(
                      child: GestureDetector(
                        onTap:
                            () =>
                                Navigator.pushNamed(context, RoutesName.login),
                        child: Text(
                          'Login',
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
