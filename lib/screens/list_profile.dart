import 'package:flutter/material.dart';
import 'package:praktikum_flutter/models/profile.dart';
import 'package:praktikum_flutter/screens/detail_profile.dart';

class ListProfile extends StatefulWidget {
  const ListProfile({super.key});

  @override
  State<ListProfile> createState() => _ListProfileState();
}

class _ListProfileState extends State<ListProfile> {
  List<Profile> profiles = [];
  int counter = 0;

  void addItem() {
    setState(() {
      counter = counter + 1;
      int rand = counter % 2 + 1;

      profiles.add(
        Profile(
          id: counter,
          name: "Rendra $counter",
          desc73: "Deskripsi $counter",
          coverPhoto: "assets/images/background$rand.jpg",
          profilePhoto: "https://picsum.photos/200/300?random=$counter",
        ),
      );
    });
  }

  void deleteItem(int id) {
    setState(() {
      profiles.removeWhere((profile) => profile.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('List Profile')),
      body: ListView.builder(
        itemCount: profiles.length,
        itemBuilder: (context, index) {
          final profile = profiles[index];

          return Dismissible(
            key: Key(profile.id.toString()),
            onDismissed: (direction) {
              deleteItem(profile.id);
            },
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(profile.profilePhoto),
              ),
              title: Text(profile.name),
              subtitle: Text(profile.desc73),
              onTap: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        DetailProfile(profile: profile),
                  ),
                );

                if (result != null) {
                  setState(() {
                    profiles[index] = result;
                  });
                }
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addItem,
        child: const Icon(Icons.add),
      ),
    );
  }
}