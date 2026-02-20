
import 'package:flutter/Material.dart';
import '../../constraints/AppRoutes.dart';

class LocationPage extends StatelessWidget {

  List<Map<String, dynamic>> name = [
    {
      "image": "assets/images/Tourist1.jpg",
      "place": "Bihar, North Bihar(Gaya)",
    },

    {"image": "assets/images/Tourist2.jpg", "place": "Bihar, Nalanda"},

    {"image": "assets/images/Tourist3.jpg", "place": "Delhi,Lotus temple"},

    {"image": "assets/images/Tourist4.jpg", "place": "Ayodhya, Ram mandir"},

    {"image": "assets/images/Tourist5.jpg", "place": "Mathura, Prem mandir"},

    {"image": "assets/images/Tourist6.jpg", "place": "Bhopal,Temples"},

    {"image": "assets/images/Tourist7.jpg", "place": "maharashtra,Hills"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 15.0),
              child: Container(
                height: 80,
                width: double.infinity,
                decoration: BoxDecoration(color: Colors.transparent),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(30),
                      child: Image(
                        image: AssetImage(
                          "assets/images/Man_profile_icon1.jpg",
                        ),
                        height: 55,
                        width: 55,
                        fit: BoxFit.cover,
                      ),
                    ),

                    Expanded(
                      child: Container(
                        height: 80,
                        width: 230,
                        decoration: BoxDecoration(color: Colors.transparent),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "Hi Travelers",
                              style: TextStyle(
                                color: Colors.black54,
                                fontSize: 17,
                              ),
                            ),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon((Icons.location_on), color: Colors.blue),
                                Text(
                                  "India, Madhubani",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    InkWell(
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.info_page);
                      },
                      child: Container(child: Icon(Icons.more_vert)),
                    ),
                  ],
                ),
              ),
            ),

            Container(
              height: 50,
              width: double.infinity,
              decoration: BoxDecoration(),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search destination...",
                  hintStyle: TextStyle(
                    color: Colors.black54,
                    fontWeight: FontWeight.w500,
                  ),
                  suffixIcon: Icon(Icons.search),
                  suffixStyle: TextStyle(
                    color: Colors.black54,
                    fontWeight: FontWeight.w500,
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(width: 0, color: Colors.white),
                  ),
                ),
              ),
            ),

            SizedBox(height: 11),

            Container(
              height: 45,
              width: 400,
              decoration: BoxDecoration(color: Colors.white),

              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 5,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      height: 45,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.black54, width: 1),
                      ),

                      child: Center(child: Text("All")),
                    ),
                    Container(
                      height: 45,
                      width: 90,
                      decoration: BoxDecoration(
                        color: Color(0xFFF6F5F3),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.black54, width: 1),
                      ),

                      child: Center(child: Text("Popular")),
                    ),
                    Container(
                      height: 45,
                      width: 100,
                      decoration: BoxDecoration(
                        color: Color(0xFFF6F5F3),

                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.black54, width: 1),
                      ),
                      child: Center(child: Text("favourite")),
                    ),
                    Container(
                      height: 45,
                      width: 120,
                      decoration: BoxDecoration(
                        color: Color(0xFFF6F5F3),

                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.black54, width: 1),
                      ),
                      child: Center(child: Text("Nearest")),
                    ),
                    Container(
                      height: 45,
                      width: 120,
                      decoration: BoxDecoration(
                        color: Color(0xFFF6F5F3),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.black54, width: 1),
                      ),

                      child: Center(child: Text("Traveled Place")),
                    ),
                    Container(
                      height: 45,
                      width: 120,
                      decoration: BoxDecoration(
                        color: Color(0xFFF6F5F3),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.black54, width: 1),
                      ),

                      child: Center(child: Text("Mountains area")),
                    ),
                    Container(
                      height: 45,
                      width: 45,
                      decoration: BoxDecoration(
                        // color: Color(0xFFF6F5F3),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.black54, width: 1),
                      ),
                      child: Center(child: Text("+")),
                    ),
                  ],
                ),
              ),
            ),

            //SizedBox(height:2),
            Expanded(
              child: SizedBox(
                child: ListView.builder(
                  scrollDirection: Axis.vertical,
                  itemCount: name.length,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        Stack(
                          children: [
                            Container(
                              margin: EdgeInsets.only(bottom: 5),
                              height: 200,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.blue,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: Image(
                                  image: AssetImage(name[index]["image"]),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),

                            Positioned(
                              // bottom:10,
                              child: Container(
                                height: 50,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 20),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        name[index]["place"],
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          Icon(
                                            (Icons.star),
                                            color: Colors.yellow,
                                          ),
                                          Icon(
                                            (Icons.star),
                                            color: Colors.yellow,
                                          ),
                                          Icon(
                                            (Icons.star),
                                            color: Colors.yellow,
                                          ),
                                          Icon(
                                            (Icons.star),
                                            color: Colors.yellow,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
