import 'package:flutter/material.dart';

class ListScroll extends StatelessWidget {
  const ListScroll({super.key});

  @override
  Widget build(BuildContext context) {
    double screenwidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
    List<Map<String, dynamic>> hotels = [
      {
        "name": "Grand Palace",
        "image":
            "https://plus.unsplash.com/premium_photo-1661964071015-d97428970584?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3MHxzZWFyY2h8MXx8aG90ZWwlMjByb29tfGVufDB8fDB8fHww",
        "star": "Five Star",
        "ratePerNight": "1800/Night",
        "rating": 4.8,
      },
      {
        "name": "Royal Crown",
        "image":
            "https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3MHxzZWFyY2h8NHx8aG90ZWwlMjByb29tfGVufDB8fDB8fHww",
        "star": "Four Star",
        "ratePerNight": "2000/Night",
        "rating": 4.5,
      },
      {
        "name": "Ocean Breaze",
        "image":
            "https://plus.unsplash.com/premium_photo-1661964402307-02267d1423f5?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3MHxzZWFyY2h8NXx8aG90ZWwlMjByb29tfGVufDB8fDB8fHww",
        "star": "Three Star",
        "ratePerNight": "1500/night",
        "rating": 4.2,
      },
      {
        "name": "Blue Horizon",
        "image":
            "https://images.unsplash.com/photo-1578683010236-d716f9a3f461?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3MHxzZWFyY2h8MTR8fGhvdGVsJTIwcm9vbXxlbnwwfHwwfHx8MA%3D%3D",
        "star": "Five Star",
        "ratePerNight": "2500/Night",
        "rating": 4.9,
      },
    ];
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 243, 242, 242),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 243, 242, 242),
        title: Text(
          "Find Your Favourite Hotel",
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),

        bottom: PreferredSize(
          preferredSize: Size.fromHeight(100),

          child: Center(
            child: FractionallySizedBox(
              widthFactor: 0.9,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.10),
                        blurRadius: 8,
                        spreadRadius: 1,
                        offset: const Offset(0, 3), // x, y
                      ),
                    ],
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: "Search for hotel",
                      prefixIcon: Icon(Icons.search),
                      isDense: true, // Makes the field more compact
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 12,
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              "Popular Hotel",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ),

          SizedBox(
            height: screenheight * 0.25,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: hotels.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Container(
                    width: screenwidth * 0.3,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.10),
                          blurRadius: 8,
                          spreadRadius: 1,
                          offset: const Offset(0, 3), // x, y
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Container(
                          height: screenheight * 0.16,
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(20),
                            ),
                            image: DecorationImage(
                              image: NetworkImage(hotels[index]["image"]!),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          hotels[index]["name"],
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          hotels[index]["star"],
                          style: TextStyle(color: Colors.grey),
                        ),
                        Row(
                          children: [
                            Text(
                              hotels[index]["ratePerNight"],
                              style: TextStyle(
                                color: Colors.lightBlueAccent,
                                fontSize: 12,
                              ),
                            ),
                            SizedBox(width: 20),
                            Text(
                              hotels[index]["rating"].toString(),
                              style: TextStyle(
                                color: Colors.lightBlueAccent,
                                fontSize: 12,
                              ),
                            ),
                            Icon(
                              Icons.star,
                              color: Colors.blueAccent,
                              size: 14,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Hotel Packages",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(width: screenwidth * 0.45),
              Text(
                "view all",
                style: TextStyle(
                  color: Colors.lightBlueAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: hotels.length,
              itemBuilder: (context, index) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      width: screenwidth * 0.9,
                      height: screenheight * 0.12,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.10),
                            blurRadius: 8,
                            spreadRadius: 1,
                            offset: const Offset(0, 3), // x, y
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: screenwidth * 0.23,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(20),
                                bottomLeft: Radius.circular(20),
                              ),
                              image: DecorationImage(
                                image: NetworkImage(hotels[index]["image"]!),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(width: screenwidth * 0.1),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                Text(
                                  hotels[index]["name"],
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  hotels[index]["star"],
                                  style: TextStyle(color: Colors.grey),
                                ),
                                Text(
                                  hotels[index]["ratePerNight"],
                                  style: TextStyle(
                                    color: Colors.lightBlueAccent,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.car_rental,
                                      color: Colors.lightBlueAccent,
                                    ),
                                    SizedBox(width: 10),
                                    Icon(
                                      Icons.radio,
                                      color: Colors.lightBlueAccent,
                                    ),
                                    SizedBox(width: 10),
                                    Icon(
                                      Icons.wifi,
                                      color: Colors.lightBlueAccent,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Spacer(),
                          Padding(
                            padding: const EdgeInsets.only(right: 0),
                            child: SizedBox(
                              width: screenwidth * 0.2,
                              height: screenheight * 0.05,
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(20),
                                      bottomLeft: Radius.circular(20),
                                    ),
                                  ),
                                ),
                                child: Text(
                                  "Book",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          
        ],
        
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        items:const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home),label: 'Home',),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Expolre'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ], ),
    );
  }
}
