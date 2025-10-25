import 'package:flutter/material.dart';
import '../mixins/validation_mixin.dart';

class SignUpScreen extends StatefulWidget {
  @override
  createState() => _LoginScreenState();
}

class _LoginScreenState extends State<SignUpScreen> with ValidationMixin {
  // Note: This is a `GlobalKey<FormState>`,
  // not a GlobalKey<MyCustomFormState>.
  final _formKey = GlobalKey<FormState>();
  String email = '';
  String password = '';

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        margin: EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: <Widget>[
              emailField(),
              Container(margin: EdgeInsets.only(top: 5)),
              passwordField(),
              Container(margin: EdgeInsets.only(top: 7)),
              signUpButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget emailField() {
    return TextFormField(
      validator: validateEmail,
      onSaved: (String? value) {
        email = value!;
      },

      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(
        labelText: "Email Address",
        hintText: 'youremail@example.com',
      ),
    );
  }

  Widget passwordField() {
    return TextFormField(
      validator: validatePassword,
      onSaved: (String? value) {
        password = value!;
      },
      // obscureText: true,
      decoration: InputDecoration(
        labelText: "Password",
        hintText: 'Enter Your Password',
      ),
    );
  }

  Widget signUpButton() {
    return SizedBox(
      width: 250,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(7),
          ),
        ),
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            _formKey.currentState!.save();
            _formKey.currentState!.reset();
            print("Email - $email");
            print("Password - $password");
          } else {
            print("Having error while signing up.");
          }
        },
        child: Text("SIGN UP"),
      ),
    );
  }
}
