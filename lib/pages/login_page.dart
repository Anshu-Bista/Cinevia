import 'package:cinevia/models/login_model.dart';
import 'package:cinevia/pages/dashboard_page.dart';
import 'package:cinevia/pages/registration_page.dart';
import 'package:cinevia/widgets/button_widget.dart';
import 'package:cinevia/widgets/textfield_widget.dart';
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final LoginModel loginModel = LoginModel();

  bool isPasswordHidden = true;
  final _formKey = GlobalKey<FormState>();
  final TapGestureRecognizer _registrationRecognizer = TapGestureRecognizer();
  final _gap = const SizedBox(height: 8);

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    _registrationRecognizer.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/bg.png'),
            fit: BoxFit.cover,
            alignment: Alignment(0.7, 0),
          ),
        ),
        child: SingleChildScrollView(
          child: SafeArea(
            child: Padding(
              padding: const .all(8.0),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    const SizedBox(height: 80),
                    Image.asset(
                      'assets/images/logo.png',
                      height: 200,
                      width: 200,
                    ),

                    const Text(
                      'Welcome back to the movies.',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: .bold,
                      ),
                    ),
                    _gap,
                    const Text(
                      'Your next favorite story is just a ticket away.',
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                    const SizedBox(height: 90),
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.7,
                      child: Column(
                        children: [
                          TextFormFielddWidget(
                            controller: emailController,
                            labelText: 'Email',
                            errorText: 'Please enter your email',
                            suffixIcon: Icons.email,
                            validator: loginModel.validateEmail,
                          ),
                          _gap,
                          TextFormFielddWidget(
                            controller: passwordController,
                            labelText: 'Password',
                            errorText: 'Please enter your password',
                            isObscure: isPasswordHidden,
                            suffixIcon: isPasswordHidden
                                ? Icons.lock
                                : Icons.lock_open,
                            onSuffixPressed: () {
                              setState(() {
                                isPasswordHidden = !isPasswordHidden;
                              });
                            },
                            validator: loginModel.validatePassword,
                          ),
                          _gap,
                          MyButtonWidget(
                            text: 'Login',
                            width: double.infinity,
                            backgroundColor: Colors.deepPurple,
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                if (loginModel.isValid) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const DashboardPage(),
                                    ),
                                  );
                                }
                              }
                            },
                          ),
                          _gap,
                          Align(
                            alignment: Alignment.bottomRight,
                            child: RichText(
                              text: TextSpan(
                                text: "Don't have an account?  ",
                                style: const TextStyle(color: Colors.white),
                                children: [
                                  TextSpan(
                                    text: 'Sign up',
                                    style: TextStyle(
                                      color: Colors.amber[300],
                                      fontWeight: .bold,
                                      fontSize: 16,
                                      decoration: TextDecoration.underline,
                                      decorationColor: Colors.amber,
                                    ),
                                    recognizer: _registrationRecognizer
                                      ..onTap = () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const RegistrationPage(),
                                          ),
                                        );
                                      },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
