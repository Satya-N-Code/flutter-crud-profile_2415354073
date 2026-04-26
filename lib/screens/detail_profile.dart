import 'dart:io';
import 'package:flutter/material.dart';
import 'package:praktikum_flutter/models/profile.dart';
import 'package:praktikum_flutter/screens/edit_profile.dart';

class DetailProfile extends StatefulWidget {
  const DetailProfile({super.key, required this.profile});

  final Profile profile;

  @override
  State<DetailProfile> createState() => _DetailProfileState();
}

class _DetailProfileState extends State<DetailProfile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Profile')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // BAGIAN GAMBAR (boleh dipertahankan)
            SizedBox(
              height: 300,
              child: Stack(
                alignment: Alignment.topCenter,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: widget.profile.coverPhoto.startsWith('assets/')
                            ? AssetImage(widget.profile.coverPhoto)
                            : FileImage(File(widget.profile.coverPhoto))
                                as ImageProvider,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 110,
                    child: CircleAvatar(
                      radius: 80,
                      backgroundImage: NetworkImage(
                        widget.profile.profilePhoto,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // DATA UTAMA
            Text(
              widget.profile.name,
              style: const TextStyle(
                  fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            Text(
              widget.profile.desc73,
              style: TextStyle(fontSize: 18, color: Colors.grey[600]),
            ),

            const SizedBox(height: 16),

            // BUTTON
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Go Back'),
            ),

            ElevatedButton(
              onPressed: () async {
                final Profile? updatedProfile = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        EditProfile(profile: widget.profile),
                  ),
                );

                if (updatedProfile != null) {
                  setState(() {
                    widget.profile.name = updatedProfile.name;
                    widget.profile.desc73 = updatedProfile.desc73;
                  });
                }
              },
              child: const Text('Edit Profile'),
            ),
          ],
        ),
      ),
    );
  }
}