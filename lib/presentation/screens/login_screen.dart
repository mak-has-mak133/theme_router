import 'package:api_http/presentation/widgets/auth_text_field.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _passwordtController = TextEditingController();
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 13),

          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 40),
                SizedBox(height: 40),
                Text(
                  'Login to account',
                  style: TextStyle(
                    fontSize: Theme.of(context).textTheme.bodyLarge!.fontSize,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  'sign in to get started!',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                    fontStyle: FontStyle.normal,
                  ),
                ),
                SizedBox(height: 25),

                AuthTextField(
                  keyboardType: TextInputType.text,
                  obscureText: true,
                  labelText: 'Password',
                  hintText: '********',
                  prefixIcon: Icons.lock,
                  controller: _passwordtController,
                  validator: _passwordValidator,
                ),
                SizedBox(height: 18),
                AuthTextField(
                  keyboardType: TextInputType.emailAddress,
                  obscureText: false,
                  labelText: 'Email Address',
                  hintText: 'name@example.com',
                  prefixIcon: Icons.email_outlined,
                  controller: _emailController,
                  validator: _emailValidator,
                ),
                SizedBox(height: 40),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      print(_emailController.text);
                      print(_passwordtController.text);
                    } else {
                      print('invalid form');
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(12),
                    ),
                  ),
                  child: Text(
                    'Login',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

String? _passwordValidator(String? value) {
  if (value == null || value.length < 8) {
    return 'password length has to be at least 8 characters';
  }
  return null;
}

String? _emailValidator(String? value) {
  if (value == null || !value.contains('@') || !value.contains('.')) {
    return 'please enter valid email';
  }
  return null;
}
