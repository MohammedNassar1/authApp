import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    this.obscureText,
    this.textEditingController,
    this.validator,
    required this.hintText,
    this.prefixIcon,
    this.suffixIcon,
  });
  final bool? obscureText;
  final TextEditingController? textEditingController;
  final String? Function(String?)? validator;
  final String hintText;
  final Icon? prefixIcon;
  final dynamic suffixIcon;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.textEditingController,
      validator: widget.validator,
      obscureText: widget.obscureText ?? false,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        hintText: widget.hintText,
        hintStyle: TextStyle(color: Color(0xffC4C7D4), fontSize: 18),
        prefixIcon: widget.prefixIcon,
        prefixIconColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.focused)) {
            {
              return Color(0xff4338CA);
            }
          } else {
            return Color(0xff777587);
          }
        }),
        suffixIcon: widget.suffixIcon,
        suffixIconColor: Color(0xff777587),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xffC9C6DA)),
          borderRadius: BorderRadius.circular(8),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xff4338CA)),
        ),
      ),
    );
  }
}
