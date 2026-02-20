import 'package:flutter/Material.dart';

class BookPage extends StatelessWidget {
  const BookPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            title: Text("ChatPage")
        ),

        body: Center(
            child: Text("Chat Page", style: TextStyle(color: Colors.black
            )
            )
        )
    );
  }
}