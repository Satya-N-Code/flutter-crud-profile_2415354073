import 'package:flutter/material.dart';
import 'package:praktikum_flutter/models/profile.dart';

class EditProfile extends StatefulWidget {
  final Profile profile;

  const EditProfile({super.key, required this.profile});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController namaController;
  late TextEditingController desc73Controller;

  @override
  void initState() {
    super.initState();

    namaController = TextEditingController(
      text: widget.profile.name,
    );

    desc73Controller = TextEditingController(
      text: widget.profile.desc73,
    );
  }

  @override
  void dispose() {
    namaController.dispose();
    desc73Controller.dispose();
    super.dispose();
  }

  void submit() {
    if (_formKey.currentState!.validate()) {
      final updatedProfile = Profile(
        id: widget.profile.id,
        name: namaController.text,
        desc73: desc73Controller.text,
        coverPhoto: widget.profile.coverPhoto,
        profilePhoto: widget.profile.profilePhoto,
      );

      Navigator.pop(context, updatedProfile);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama',
                ),
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: desc73Controller,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi (desc73)',
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: submit,
                child: const Text('Simpan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}