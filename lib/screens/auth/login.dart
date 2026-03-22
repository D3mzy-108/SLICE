import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:slice/components/auth/login_form.dart';
import 'package:slice/components/auth/otp_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isLoginFormSubmitted = false;
  String emailAddress = '';

  _submitLoginForm(String email) {
    // TODO: MAKE API CALL TO LOGIN

    // UPDATE STATE
    emailAddress = email;
    isLoginFormSubmitted = true;
    setState(() {});
  }

  _verifyOTP(String value) {
    // TODO: MAKE API CALL TO VERIFY OTP
    print('OTP VERIFIED!! [$value]');

    // NAVIGATE TO HOME PAGE
  }

  @override
  Widget build(BuildContext context) {
    bool isSmallScreen = MediaQuery.of(context).size.width < 540;

    return Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/auth-bg.png'),
            fit: BoxFit.cover,
            repeat: ImageRepeat.noRepeat,
            alignment: Alignment.bottomCenter,
          ),
        ),
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          padding: EdgeInsets.all(isSmallScreen ? 20.0 : 40.0),
          alignment: Alignment.center,
          color: Colors.black12,

          // FLOATING CONTAINER
          child: Container(
            width: MediaQuery.of(context).size.width,
            constraints: BoxConstraints(maxWidth: 540.0),
            padding: EdgeInsets.symmetric(vertical: 40.0, horizontal: 20.0),
            clipBehavior: Clip.antiAlias,
            decoration: ShapeDecoration(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(32.0),
                side: BorderSide(
                  width: 3.0,
                  color: Theme.of(
                    context,
                  ).colorScheme.surface.withValues(alpha: 0.4),
                  style: BorderStyle.solid,
                  strokeAlign: 3.0,
                ),
              ),
              color: Theme.of(
                context,
              ).colorScheme.surface.withValues(alpha: 0.3),
            ),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 40.0,
                    backgroundImage: AssetImage('assets/images/logo.png'),
                  ),
                  SizedBox(height: 30.0),
                  Text(
                    'SLICE',
                    style: Theme.of(context).textTheme.displayLarge,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 10.0),

                  // LOGIN FORM
                  if (!isLoginFormSubmitted)
                    LoginForm(onFormSubmit: _submitLoginForm)
                  // OTP FIELD
                  else
                    OtpForm(email: emailAddress, onFormSubmit: _verifyOTP),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
