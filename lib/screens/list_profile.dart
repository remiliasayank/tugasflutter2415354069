import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:testing/models/profile.dart';
import 'package:testing/screens/detail_profile.dart';

class ListProfile extends StatefulWidget {
  const ListProfile({super.key});

  @override
  State<ListProfile> createState() => _ListProfileState();
}

class _ListProfileState extends State<ListProfile> {
  List <Profile> profiles = [];

  void addItem() {
    setState(() {
      int lastIndex = profiles.length;
      profiles.add(
        Profile(
          id: lastIndex + 1, 
          nama: 'remiliasayank ${lastIndex + 1}', 
          bio: 'sigma ${lastIndex + 1}', raja69: ''
        ));
    });
  }

  void deleteItem(int index) {
    setState(() {
      profiles.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('List Profile'),backgroundColor: Colors.blue),
      body: ListView.builder(
        itemCount: profiles.length,
        itemBuilder: (context, index) {
          final profile = profiles[index]; 
          return Dismissible(
            key: Key(index .toString()),
            onDismissed: (direction){
              final deletedItem = profiles[index];
              deleteItem(index);
              Fluttertoast.showToast(
                msg: "Profile ${deletedItem.nama} berhasil dihapus",
              );
            },
           child: ListTile(
            leading: CircleAvatar(
              backgroundImage: Image.network(
                "https://i.pinimg.com/1200x/33/6a/d1/336ad16f7e6726cbeb117a85d7e1235e.jpg"
              ).image,
            ),
            title: Text(profile. nama),
            subtitle: Text(profile.bio),
            onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailProfile(profile: profile,),
                ),
              ),
          )
          );
        },
      ),
         
      floatingActionButton: FloatingActionButton(
        onPressed: addItem,
        child: Icon(Icons.add),
      ),
    );
  }
}