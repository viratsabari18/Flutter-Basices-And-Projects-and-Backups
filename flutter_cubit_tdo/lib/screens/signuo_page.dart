import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_cubit_tdo/cubit/authmanager.dart';
import 'package:flutter_cubit_tdo/cubit/authstate.dart';

class SignuoPage extends StatelessWidget {
  SignuoPage({super.key});

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: BlocConsumer<Authmanager, Authstate>(
          builder: (context, state) {
            return Column(
              children: [
                Text("sign up page"),
                TextField(
                  controller: emailController,
                  decoration: const InputDecoration(labelText: "Email"),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: "Password"),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    context.read<Authmanager>().signup(
                      emailController.text,
                      passwordController.text,
                    );
                  },
                  child:
                      state is LoadingState
                          ? CircularProgressIndicator()
                          : Text("sign up"),
                ),
              ],
            );
          },
          listener: (context, state) {

            if (state is AuthSuccess) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.text)));
            }
            if (state is AuthFailure) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.errText)));
            }
          },
        ),
      ),
    );
  }
}
