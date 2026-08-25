import 'package:authapp/Cache/cache_helper.dart';
import 'package:authapp/core/api/dio_consumer.dart';
import 'package:authapp/cubit/auth_cubit.dart';
import 'package:authapp/pages/proflie_page.dart';
import 'package:authapp/pages/sign_in_page.dart';
import 'package:authapp/pages/sign_up_page.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  CacheHelper().init();
  runApp(authApp());
}

class authApp extends StatelessWidget {
  const authApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(api: DioConsumer(dio: Dio())),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: {
          'signin': (context) => SignInPage(),
          'signup': (context) => SignUpPage(),
          'profile': (context) => ProfliePage(),
        },
        initialRoute: 'profile',
      ),
    );
  }
}
