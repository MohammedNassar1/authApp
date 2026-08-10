import 'package:authapp/cubit/auth_cubit.dart';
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
        listener: (context, state) {
          if (state is SignInSuccess) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('success')));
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

                    TextFormField(
                      controller: BlocProvider.of<AuthCubit>(context).email,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return ('Please Enter Your Email');
                        }
                        if (!value.contains("@")) {
                          return ('Please Enter a valid Email');
                        } else
                          return null;
                      },
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(vertical: 15),
                        hintText: 'Name@company.com',
                        hintStyle: TextStyle(color: Color(0xffC4C7D4)),
                        prefixIcon: Icon(Icons.email_outlined),
                        prefixIconColor: WidgetStateColor.resolveWith((states) {
                          if (states.contains(WidgetState.focused)) {
                            {
                              return Color(0xff4338CA);
                            }
                          } else {
                            return Color(0xff777587);
                          }
                        }),

                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Color(0xffC9C6DA)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Color(0xff4338CA)),
                        ),
                      ),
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
                    TextFormField(
                      controller: BlocProvider.of<AuthCubit>(context).password,

                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return ('Please Enter Your Password');
                        }
                        if (value.length < 8) {
                          return ('Password must be at least 8 characters');
                        } else
                          return null;
                      },
                      obscureText: isPasswordHidden,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(vertical: 15),
                        hintText: '. . . . . . . . .',
                        hintStyle: TextStyle(
                          color: Color(0xffC4C7D4),
                          fontSize: 18,
                        ),
                        prefixIcon: Icon(Icons.lock_outline),
                        prefixIconColor: WidgetStateColor.resolveWith((states) {
                          if (states.contains(WidgetState.focused)) {
                            {
                              return Color(0xff4338CA);
                            }
                          } else {
                            return Color(0xff777587);
                          }
                        }),
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              isPasswordHidden = !isPasswordHidden;
                            });
                          },
                          icon: Icon(
                            isPasswordHidden
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                        ),
                        suffixIconColor: Color(0xff777587),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Color(0xffC9C6DA)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Color(0xff4338CA)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    state is AuthLoading
                        ? CircularProgressIndicator()
                        : ElevatedButton(
                            onPressed: () {
                              BlocProvider.of<AuthCubit>(context).signIn();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xff3525CD),
                              fixedSize: Size(450, 55),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),

                            child: Text(
                              'Sign In',
                              style: GoogleFonts.manrope(
                                textStyle: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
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
                          onPressed: () {},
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
