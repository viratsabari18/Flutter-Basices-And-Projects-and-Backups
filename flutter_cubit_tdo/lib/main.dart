import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_cubit_tdo/cubit/authmanager.dart';
import 'package:flutter_cubit_tdo/screens/login_page.dart';


void main() {
  runApp(
    BlocProvider(
      create: (_) =>Authmanager(),
      child: MaterialApp(
        home: LoginPage(),
      ),
    ),
  );
}

