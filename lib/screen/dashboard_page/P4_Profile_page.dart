import 'package:flutter/Material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            title: Text("ChatPage")
        ),

        body: Center(
            child: Text("profilePage", style: TextStyle(color: Colors.black
            )
            )
        )
    );
  }
}