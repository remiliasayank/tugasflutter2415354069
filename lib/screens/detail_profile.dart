import 'package:flutter/material.dart';
import 'package:testing/models/profile.dart';
import 'package:testing/screens/edit_profile.dart';

class DetailProfile extends StatefulWidget {
  const DetailProfile({super.key, required this.profile});

  final Profile profile;

  @override
  State<DetailProfile> createState() => _DetailProfileState();
}

class _DetailProfileState extends State<DetailProfile> {
  late Profile _profile;

  @override
  void initState() {
    super.initState();
    _profile = widget.profile;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Profile'),
        backgroundColor: Color(const Color.fromARGB(255, 255, 208, 0).value),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 300,
              child: Stack(
                alignment: Alignment.topCenter,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/background.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 110,
                    child: CircleAvatar(
                      radius: 80,
                      backgroundImage: NetworkImage(
                        'https://i.pinimg.com/1200x/33/6a/d1/336ad16f7e6726cbeb117a85d7e1235e.jpg',
                      ),
                    ),
                  )
                ],
              ),
            ),

            Text(
              _profile.nama,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),

            Text(
              _profile.bio,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Lorem ipsum dolor sit amet, consectetur adipiscing elit...',
                textAlign: TextAlign.justify,
                style: TextStyle(fontSize: 14),
              ),
            ),

            SizedBox(height: 16),

            ElevatedButton(
              onPressed: () async {
                final Profile? updatedProfile = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => EditProfile(profile: _profile),
                  ),
                );

                if (updatedProfile != null) {
                  setState(() {
                    _profile = updatedProfile;
                  });
                }
              },
              child: Text('Edit Profile'),
            ),

            SizedBox(height: 8),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, _profile); 
              },
              child: Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }
}