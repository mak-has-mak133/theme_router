import 'package:api_http/presentation/app_router.dart';
import 'package:api_http/presentation/widgets/auth_text_field.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _passwordtController = TextEditingController();
  final _emailController = TextEditingController();
  @override
  void dispose() {
    _nameController.dispose();
    _passwordtController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              context.go(AppRoutes.login.path);
            },
            icon: Icon(Icons.login_outlined),
          ),
          SizedBox(width: 10),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 13),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 40),
                Text(
                  'Create an Account',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 16),
                Text(
                  'sign up to get started!',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                    fontStyle: FontStyle.normal,
                  ),
                ),
                SizedBox(height: 25),
                AuthTextField(
                  keyboardType: TextInputType.name,
                  obscureText: false,
                  labelText: 'Full Name',
                  hintText: 'John Doe',
                  prefixIcon: Icons.person,
                  controller: _nameController,
                  validator: _nameValidator,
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
                SizedBox(height: 18),
                AuthTextField(
                  keyboardType: TextInputType.text,
                  obscureText: true,
                  labelText: 'Password',
                  hintText: '********',
                  prefixIcon: Icons.lock,
                  controller: _passwordtController,
                  validator: _passwordValidator,
                ),
                SizedBox(height: 40),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      print(_nameController.text);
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
                    'Create Account',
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

String? _nameValidator(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'please enter name';
  }
  return null;
}

String? _emailValidator(String? value) {
  if (value == null || !value.contains('@') || !value.contains('.')) {
    return 'please enter valid email';
  }
  return null;
}

String? _passwordValidator(String? value) {
  if (value == null || value.length < 8) {
    return 'password length has to be at least 8 characters';
  }
  return null;
}
