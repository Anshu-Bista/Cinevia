import 'package:cinevia/widgets/textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class LoginPage extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController nameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 50),
          Text("data"),
          Text("data"),
          MyTextFieldWidget(
            controller: nameController,
            labelText: "Name",
            errorText: "Please enter your name",
            suffixIcon: Icons.person,
          ),
        ],
      ),
    );
  }
}
