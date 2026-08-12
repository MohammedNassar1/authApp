import 'package:authapp/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({super.key, required this.text, this.onpressed});
  final String text;
  final Function()? onpressed;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        BlocProvider.of<AuthCubit>(context).signIn();
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xff3525CD),
        fixedSize: Size(450, 55),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),

      child: Text(
        text,
        style: GoogleFonts.manrope(
          textStyle: TextStyle(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
