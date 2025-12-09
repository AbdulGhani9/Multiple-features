import 'package:advanceui/features/auth/data/datasource/login_remote.dart';
import 'package:advanceui/features/auth/data/datasource/signup_remote.dart';
import 'package:advanceui/features/auth/data/repository/auth_repo.dart';
import 'package:advanceui/features/auth/logic/auth_cubit.dart';
import 'package:advanceui/features/auth/screens/login.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(
        authRepo: AuthRepo(
          loginRemote: LoginRemote(Dio()),
          signupRemote: SignupRemote(dio: Dio()),
        ),
      ),
      child: MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: LoginScreen(),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}
