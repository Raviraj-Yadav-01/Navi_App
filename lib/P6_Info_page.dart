

import 'package:flutter/Material.dart';

class InfoPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [

          ListTile(
            title: Row(
              children: [
                Icon(Icons.dark_mode),

                SizedBox(width: 11),

                Text("Dark Mode"),
              ],
            ),
          ),

          ListTile(
            title: Row(
              children: [
                Icon(Icons.settings),

                SizedBox(width: 11),

                Text("Setting"),
              ],
            ),
          ),

          ListTile(

            title: Row(
              children: [
                Icon(Icons.logout),

                SizedBox(width: 11),

                Text("LogOut"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}