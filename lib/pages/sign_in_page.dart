import 'package:authapp/cubit/auth_cubit.dart';
import 'package:authapp/widgets/custom_elevated_button.dart';
import 'package:authapp/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  bool isPasswordHidden = true;
  GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) async {
          if (state is SignInSuccess) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('success')));
            await BlocProvider.of<AuthCubit>(context).get();
            Navigator.pushNamed(context, 'profile');
          }
          if (state is SignInFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('failure')));
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Color(0xffF8F9FF),
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome Back',
                      style: GoogleFonts.manrope(
                        textStyle: TextStyle(
                          color: Color(0xff0B1C30),
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(
                      'Access your secure profile to manage your       account and security settings.',
                      style: GoogleFonts.manrope(
                        textStyle: TextStyle(color: Color(0xff464555)),
                        fontSize: 14,
                      ),
                    ),
                    SizedBox(height: 30),
                    Text(
                      'EMAIL ADDRESS',
                      style: GoogleFonts.manrope(
                        textStyle: TextStyle(color: Color(0xff464555)),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 6),

                    CustomTextField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "please put your Email";
                        }
                      },
                      textEditingController: BlocProvider.of<AuthCubit>(
                        context,
                      ).email,
                      hintText: 'name@company.com',
                      prefixIcon: Icon(Icons.email_outlined),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'PASSWEORD',
                          style: GoogleFonts.manrope(
                            textStyle: TextStyle(color: Color(0xff464555)),
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          'Forget Password?',
                          style: GoogleFonts.manrope(
                            textStyle: TextStyle(
                              color: Color(0xff3525CD),
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    CustomTextField(
                      obscureText: isPasswordHidden,
                      textEditingController: BlocProvider.of<AuthCubit>(
                        context,
                      ).password,
                      hintText: '.............',
                      prefixIcon: Icon(Icons.lock_outlined),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            isPasswordHidden = !isPasswordHidden;
                          });
                        },
                        icon: isPasswordHidden
                            ? Icon(Icons.visibility)
                            : Icon(Icons.visibility_off),
                      ),
                    ),
                    const SizedBox(height: 18),
                    state is AuthLoading
                        ? Center(child: CircularProgressIndicator())
                        : CustomElevatedButton(
                            text: 'SignIn',
                            onpressed: () =>
                                BlocProvider.of<AuthCubit>(context).signIn(),
                          ),
                    const SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Don\'t have an account?',
                          style: GoogleFonts.manrope(
                            textStyle: TextStyle(
                              color: Color(0xff464555),
                              fontSize: 16,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, 'signup');
                          },
                          style: TextButton.styleFrom(padding: EdgeInsets.zero),
                          child: Text(
                            'Sign Up',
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
        },
      ),
    );
  }
}
