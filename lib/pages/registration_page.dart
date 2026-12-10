import 'package:cinevia/pages/login_page.dart';
import 'package:cinevia/widgets/button_widget.dart';
import 'package:cinevia/widgets/textfield_widget.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  bool isPasswordHidden = true;
  bool isConfirmPasswordHidden = true;

  final _formKey = GlobalKey<FormState>();
  final TapGestureRecognizer _loginRecognizer = TapGestureRecognizer();
  final _gap = SizedBox(height: 14);

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    mobileController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    _loginRecognizer.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/bg.png'),
            fit: BoxFit.cover,
            alignment: Alignment(0.7, 0),
          ),
        ),
        child: SingleChildScrollView(
          child: SafeArea(
            child: Padding(
              padding: .all(8),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    SizedBox(height: 90),
                    Image.asset(
                      "assets/images/logo.png",
                      height: 100,
                      width: 200,
                    ),
                    Text(
                      "Every story begins somewhere.",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: .bold,
                      ),
                    ),
                    _gap,
                    SizedBox(
                      width: 300,
                      child: Text(
                        "Create your account and let your next movie adventure begin.",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                    SizedBox(height: 60),
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.7,
                      child: Column(
                        children: [
                          MyTextFieldWidget(
                            controller: nameController,
                            labelText: "Name",
                            errorText: "Please enter your name",
                            suffixIcon: Icons.person,
                          ),
                          _gap,
                          MyTextFieldWidget(
                            controller: emailController,
                            labelText: "Email",
                            errorText: "Please enter your email",
                            suffixIcon: Icons.email,
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return "Please enter your email";
                              }

                              if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$')
                                  .hasMatch(value.trim())) {
                                return "Enter a valid email address";
                              }

                              return null;
                            },
                          ),
                          _gap,
                          MyTextFieldWidget(
                            controller: mobileController,
                            labelText: "Mobile Number",
                            errorText: "Please enter your mobile number",
                            suffixIcon: Icons.phone,
                            keyboardType: TextInputType.phone,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return "Please enter your mobile number";
                              }

                              if (!RegExp(r'^\+?[0-9]{7,15}$')
                                  .hasMatch(value.trim())) {
                                return "Enter a valid mobile number";
                              }

                              return null;
                            },
                          ),
                          _gap,
                          MyTextFieldWidget(
                            controller: passwordController,
                            labelText: "Password",
                            errorText: "Please enter your password",
                            isObscure: isPasswordHidden,
                            suffixIcon: isPasswordHidden
                                ? Icons.lock
                                : Icons.lock_open,
                            onSuffixPressed: () {
                              setState(() {
                                isPasswordHidden = !isPasswordHidden;
                              });
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter your password";
                              }

                              if (value.length < 8) {
                                return "Password must contain at least 8 characters";
                              }

                              return null;
                            },
                          ),
                          _gap,
                          MyTextFieldWidget(
                            controller: confirmPasswordController,
                            labelText: "Confirm Password",
                            errorText: "Please enter your confirmed password",
                            isObscure: isConfirmPasswordHidden,
                            suffixIcon: isConfirmPasswordHidden
                                ? Icons.lock
                                : Icons.lock_open,
                            onSuffixPressed: () {
                              setState(() {
                                isConfirmPasswordHidden =
                                    !isConfirmPasswordHidden;
                              });
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please confirm your password";
                              }

                              if (value != passwordController.text) {
                                return "Passwords do not match";
                              }

                              return null;
                            },
                          ),
                          _gap,
                          MyButtonWidget(
                            text: "Sign Up",
                            width: double.infinity,
                            backgroundColor: Colors.deepPurple,
                            foregroundColor: Colors.white,
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LoginPage(),
                                ),
                              );
                            },
                          ),
                          _gap,
                          Align(
                            alignment: Alignment.bottomRight,
                            child: RichText(
                              text: TextSpan(
                                text: "Already have an account?  ",
                                style: TextStyle(color: Colors.white),
                                children: [
                                  TextSpan(
                                    text: "Login",
                                    style: TextStyle(
                                      color: Colors.amber[300],
                                      fontWeight: .bold,
                                      fontSize: 16,
                                      decoration: TextDecoration.underline,
                                      decorationColor: Colors.amber,
                                    ),
                                    recognizer: _loginRecognizer
                                      ..onTap = () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => LoginPage(),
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
