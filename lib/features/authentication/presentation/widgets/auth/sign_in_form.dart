import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../posts/presentation/pages/posts_page.dart';
import '../../../domain/entities/sign_in_entity.dart';
import '../../bloc/authentication/auth_bloc.dart';
import '../../pages/auth/sign_up_page.dart';
import '../../pages/auth/verify_email.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool isVisible = false;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: TextFormField(
                controller: _usernameController,
                decoration: const InputDecoration(
                  labelText: 'E-mail',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Por favor, insira seu e-mail';
                  } else if (!EmailValidator.validate(value)) {
                    return 'Por favor, insira um e-mail válido';
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(height: 20),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: TextFormField(
                controller: _passwordController,
                obscureText: isVisible ? false : true,
                decoration: InputDecoration(
                  labelText: 'Senha',
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(
                      isVisible ? Icons.visibility : Icons.visibility_off,
                      color: Colors.grey,
                    ),
                    onPressed: () {
                      setState(() {
                        isVisible = !isVisible;
                      });
                    },
                  ),
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Por favor, insira sua senha';
                  } else if (value.length < 5) {
                    return 'A senha deve conter mais de cinco caracteres.';
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(height: 20),
            BlocConsumer<AuthBloc, AuthState>(
              listener: (context, state) {
                if (state is SignedInState) {
                  BlocProvider.of<AuthBloc>(context).add(CheckLoggingInEvent());
                } else if (state is SignedInPageState) {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => const PostsPage()),
                  );
                } else if (state is VerifyEmailPageState) {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const VerifyEmail(),
                    ),
                  );
                  BlocProvider.of<AuthBloc>(
                    context,
                  ).add(SendEmailVerificationEvent());
                }
              },
              builder: (context, state) {
                if (state is LoadingState) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ErrorAuthState) {
                  return Column(
                    children: [
                      Center(child: Text(state.message)),
                      ElevatedButton(
                        onPressed: () {
                          BlocProvider.of<AuthBloc>(context).add(
                            SignInEvent(
                              signInEntity: SignInEntity(
                                password: _passwordController.text,
                                email: _usernameController.text,
                              ),
                            ),
                          );
                        },
                        style: ButtonStyle(
                          shape:
                              MaterialStateProperty.all<RoundedRectangleBorder>(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                              ),
                          minimumSize: MaterialStateProperty.all(
                            const Size(500, 50),
                          ),
                          textStyle: MaterialStateProperty.all(
                            const TextStyle(fontSize: 18),
                          ),
                        ),
                        child: Text(
                          'Entrar',
                          style: TextStyle(
                            color: ThemeData.light().primaryColor,
                          ),
                        ),
                      ),
                    ],
                  );
                }
                return ElevatedButton(
                  onPressed: () {
                    BlocProvider.of<AuthBloc>(context).add(
                      SignInEvent(
                        signInEntity: SignInEntity(
                          password: _passwordController.text,
                          email: _usernameController.text,
                        ),
                      ),
                    );
                  },
                  style: ButtonStyle(
                    shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    minimumSize: MaterialStateProperty.all(const Size(500, 50)),
                    textStyle: MaterialStateProperty.all(
                      const TextStyle(fontSize: 18),
                    ),
                  ),
                  child: Text(
                    'Entrar',
                    style: TextStyle(color: ThemeData.light().primaryColor),
                  ),
                );
              },
            ),
            Container(
              margin: const EdgeInsets.all(20),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 500),
                    child: const Divider(thickness: 2, color: Colors.grey),
                  ),
                  Positioned(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.black),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 3,
                      ),
                      child: Text(
                        'OU',
                        style: TextStyle(color: ThemeData.light().primaryColor),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Precisa de uma conta?"),
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const SignUp()),
                    );
                  },
                  child: Text(
                    "Cadastrar",
                    style: TextStyle(color: ThemeData.light().primaryColor),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget optionsBox({
    Color? color,
    required String? imagePath,
    required Function? onPressed,
  }) {
    return InkWell(
      onTap: () {
        onPressed!();
      },
      child: Container(
        height: 50,
        margin: const EdgeInsets.only(top: 0, bottom: 20, left: 10, right: 10),
        width: 50,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.blue),
          borderRadius: BorderRadius.circular(50),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Image.asset(imagePath!, color: color),
        ),
      ),
    );
  }
}
