import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/profile.dart';
import '../bloc/profile_bloc.dart';
import '../bloc/profile_event.dart';
import '../bloc/profile_state.dart';

class ProfileForm extends StatefulWidget {
  final ProfileEntity profile;

  const ProfileForm({super.key, required this.profile});

  @override
  State<ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<ProfileForm> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _usernameController;
  late TextEditingController _ageController;
  late TextEditingController _interestsController;
  late TextEditingController _imageUrlController;
  late TextEditingController _postsCountController;

  @override
  void initState() {
    super.initState();
    _usernameController = TextEditingController(text: widget.profile.username);
    _ageController = TextEditingController(
      text: widget.profile.age != null ? widget.profile.age.toString() : "",
    );
    _interestsController = TextEditingController(
      text: widget.profile.interests?.join(", ") ?? "",
    );
    _imageUrlController = TextEditingController(
      text: widget.profile.imageUrl ?? "",
    );
    _postsCountController = TextEditingController(
      text: widget.profile.postsCount.toString(),
    );
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _ageController.dispose();
    _interestsController.dispose();
    _imageUrlController.dispose();
    _postsCountController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    if (_formKey.currentState!.validate()) {
      final updatedProfile = ProfileEntity(
        uid: widget.profile.uid,
        username: _usernameController.text,
        age: _ageController.text.isNotEmpty
            ? int.tryParse(_ageController.text)
            : null,
        interests: _interestsController.text.isNotEmpty
            ? _interestsController.text.split(",").map((e) => e.trim()).toList()
            : [],
        imageUrl: _imageUrlController.text.isNotEmpty
            ? _imageUrlController.text
            : null,
        postsCount: _postsCountController.text.isNotEmpty
            ? int.tryParse(_postsCountController.text) ?? 0
            : 0,
      );

      context.read<ProfileBloc>().add(UpdateProfileEvent(updatedProfile));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileBloc, ProfileState>(
      listener: (context, state) {
        if (state is ProfileUpdated) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Perfil atualizado com sucesso!")),
          );
        } else if (state is ProfileError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text("Erro: ${state.message}")));
        }
      },
      builder: (context, state) {
        if (state is ProfileLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        return Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              CircleAvatar(
                radius: 100,
                backgroundImage: _imageUrlController.text.isNotEmpty
                    ? NetworkImage(_imageUrlController.text, scale: 0.10)
                    : const AssetImage('assets/logo-magnum.png')
                          as ImageProvider,
              ),
              const SizedBox(height: 16),

              // Username
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 500),
                child: TextFormField(
                  controller: _usernameController,
                  decoration: const InputDecoration(
                    labelText: "Nome de usuário",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) => value == null || value.isEmpty
                      ? "Campo obrigatório"
                      : null,
                ),
              ),
              const SizedBox(height: 12),

              // Idade
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 500),
                child: TextFormField(
                  controller: _ageController,
                  decoration: const InputDecoration(
                    labelText: "Idade",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) => value == null || value.isEmpty
                      ? "Campo obrigatório"
                      : null,
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(height: 12),

              // Interests
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 500),
                child: TextFormField(
                  controller: _interestsController,
                  decoration: const InputDecoration(
                    labelText: "Interesses (separados por vírgula)",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) => value == null || value.isEmpty
                      ? "Campo obrigatório"
                      : null,
                ),
              ),
              const SizedBox(height: 16),
              // Posts count
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 500),
                child: TextFormField(
                  controller: _postsCountController,
                  decoration: const InputDecoration(
                    labelText: "Posts",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) => value == null || value.isEmpty
                      ? "Campo obrigatório"
                      : null,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveProfile,
                child: const Text("Salvar"),
              ),
            ],
          ),
        );
      },
    );
  }
}
