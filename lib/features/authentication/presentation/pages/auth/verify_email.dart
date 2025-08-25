import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../posts/presentation/pages/posts_page.dart';
import '../../bloc/authentication/auth_bloc.dart';

class VerifyEmail extends StatefulWidget {
  const VerifyEmail({Key? key}) : super(key: key);

  @override
  State<VerifyEmail> createState() => _VerifyEmailState();
}

class _VerifyEmailState extends State<VerifyEmail> {
  @override
  void initState() {
    BlocProvider.of<AuthBloc>(context).add(CheckEmailVerificationEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(50),
              child: Image(image: AssetImage('assets/email_verify.png')),
            ),
            const Padding(
              padding: EdgeInsets.all(20.0),
              child: Text(
                'Verifique seu endereço de E-mail',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ),
            BlocConsumer<AuthBloc, AuthState>(
              listener: (BuildContext context, AuthState state) {
                if (state is EmailIsVerifiedState) {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const PostsPage()),
                  );
                }
              },
              builder: (context, state) {
                if (state is EmailIsSentState) {
                  return const Center(
                    child: Text(
                      'Um e-mail de verificação foi enviado; por favor, verifique sua conta para continuar.',
                      textAlign: TextAlign.center,
                    ),
                  );
                } else if (state is ErrorAuthState) {
                  return Center(
                    child: Text(
                      state.message,
                      style: const TextStyle(color: Colors.red),
                      textAlign: TextAlign.center,
                    ),
                  );
                } else {
                  return const Center(
                    child: Text(
                      'Enviando e-mail de verificação...',
                      textAlign: TextAlign.center,
                    ),
                  );
                }
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Não recebeu nenhum e-mail?"),
                TextButton(
                  onPressed: () {
                    BlocProvider.of<AuthBloc>(
                      context,
                    ).add(SendEmailVerificationEvent());
                  },
                  child: const Text("reenviar e-mail"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
