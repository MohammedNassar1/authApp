import 'dart:io';

import 'package:authapp/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class CustomCircleAvatar extends StatelessWidget {
  const CustomCircleAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        return Stack(
          children: [
            BlocProvider.of<AuthCubit>(context).uploadPic == null
                ? CircleAvatar(
                    radius: 80,
                    backgroundColor: Color(0xffd1d1d3),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/man.png',
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                      ),
                    ),
                  )
                : CircleAvatar(
                    radius: 80,
                    backgroundImage: FileImage(
                      File(context.read<AuthCubit>().uploadPic!.path),
                    ),
                  ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                ),

                child: IconButton(
                  color: Colors.white,
                  iconSize: 30,
                  onPressed: () {
                    ImagePicker()
                        .pickImage(source: ImageSource.gallery)
                        .then(
                          (value) => BlocProvider.of<AuthCubit>(
                            context,
                          ).uploadProfilePic(value!),
                        );
                  },
                  icon: Icon(Icons.camera_alt_outlined),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
