import 'package:authapp/widgets/custom_circle_avatar.dart';
import 'package:authapp/widgets/custom_elevated_button.dart';
import 'package:authapp/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  bool isPasswordhidden = true;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Text(
                'Create Account',
                style: GoogleFonts.manrope(
                  textStyle: TextStyle(
                    fontSize: 28,
                    color: Color(0xff0B1C30),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                'Join our secure communitey and start managing your digital life today',
                textAlign: TextAlign.center,
                style: GoogleFonts.manrope(
                  textStyle: TextStyle(fontSize: 18),
                  color: Color(0xff0B1C30),
                ),
              ),
              const SizedBox(height: 32),
              CustomCircleAvatar(),
              const SizedBox(height: 32),
              Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Text(
                    'Full name',
                    textAlign: TextAlign.left,
                    style: GoogleFonts.manrope(
                      textStyle: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              CustomTextField(
                hintText: 'MohamedTamer',
                suffixIcon: Icon(Icons.person_outlined),
              ),
              const SizedBox(height: 24),

              Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Text(
                    'Email Address',
                    textAlign: TextAlign.left,
                    style: GoogleFonts.manrope(
                      textStyle: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              CustomTextField(
                hintText: 'mohamed@exmaple.com',
                suffixIcon: Icon(Icons.email_outlined),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Text(
                    'Password',
                    textAlign: TextAlign.left,
                    style: GoogleFonts.manrope(
                      textStyle: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              CustomTextField(
                obscureText: isPasswordhidden,
                hintText: '.........',
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      isPasswordhidden = !isPasswordhidden;
                    });
                  },
                  icon: isPasswordhidden
                      ? Icon(Icons.visibility)
                      : Icon(Icons.visibility_off),
                ),
              ),
              const SizedBox(height: 50),
              CustomElevatedButton(text: 'Sign Up'),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account?',
                    style: GoogleFonts.manrope(
                      textStyle: TextStyle(
                        color: Color(0xff464555),
                        fontSize: 16,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, 'signin');
                    },
                    style: TextButton.styleFrom(padding: EdgeInsets.zero),
                    child: Text(
                      'Sign In',
                      style: GoogleFonts.manrope(
                        textStyle: TextStyle(
                          color: Color(0xff3525CD),
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
