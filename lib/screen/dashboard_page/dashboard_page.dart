import 'package:flutter/Material.dart';

import 'P1_Location.dart';
import '../../screen/dashboard_page/P2_Booking_page.dart';
import 'P3_Chat_page.dart';
import 'P4_Profile_page.dart';

class DashBoardPage extends StatefulWidget{
  const DashBoardPage({super.key});

  @override
  State<DashBoardPage> createState() => _DashBoardPageState();
}

class _DashBoardPageState extends State<DashBoardPage> {

  int pageIndex = 0;

  List<Widget> myPages = [
    LocationPage(),
    BookPage(),
    ChatPage(),
    ProfilePage(),

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     /* appBar:AppBar(
        title:Text("DashBoard"),
        centerTitle:true,
      ),*/

      body:myPages[pageIndex],

      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor:Colors.blue,
        unselectedItemColor:Colors.black,

        onTap: (index){
      pageIndex = index;
          setState(() {});
      },

        currentIndex : pageIndex,
        items:[
          BottomNavigationBarItem(icon:Icon(Icons.location_on_outlined),label:"Location"),
          BottomNavigationBarItem(icon:Icon(Icons.home),label:"home"),
          BottomNavigationBarItem(icon:Icon(Icons.mark_unread_chat_alt_outlined),label:"Chat"),
          BottomNavigationBarItem(icon:Icon(Icons.person_pin),label:"Profile"),
        ]
      ),

    );
  }
}