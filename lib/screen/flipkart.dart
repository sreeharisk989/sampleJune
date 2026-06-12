import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Flipkart extends StatefulWidget {
  const Flipkart({super.key});

  @override
  State<Flipkart> createState() => _FlipkartState();
}

class _FlipkartState extends State<Flipkart> {
  @override
  Widget build(BuildContext context) {
    double screenwidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;

    return DefaultTabController(
      length: 5,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                expandedHeight: 260,
                floating: false,
                pinned: true,
                snap: false,
      
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          const Color.fromARGB(255, 248, 158, 23),
                          const Color.fromARGB(255, 255, 243, 134),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
      
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // TOP ROW (Flipkart + Travel)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: 45,
                                width: screenwidth * 0.42,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: Colors.yellowAccent,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Text(
                                  "Flipkart",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
      
                              Container(
                                height: 45,
                                width: screenwidth * 0.42,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Text(
                                  "Travel",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
      
                          const SizedBox(height: 15),
      
                          // HOME ROW
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: screenheight * 0.03,
                                width: screenwidth * 0.785,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(255, 231, 214, 153),
                              
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 5),
                                  child: Row(
                                    children: [
                                      Icon(Icons.home, size: 20),
                                      SizedBox(width: 5),
                                      Text(
                                        "HOME",
                                        style: TextStyle(fontWeight: FontWeight.bold),
                                      ),
                                      SizedBox(width: 7),
                                      Text("Kalanjoor House, Kottayam"),
                                      SizedBox(width: screenwidth * 0.13),
                                      FaIcon(FontAwesomeIcons.angleDown),
                                    ],
                                  ),
                                ),
                              ),
                              Container(
                            height: screenheight * 0.03,
                            width: screenwidth * 0.1,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                            ],
                          ),
                          
                        ],
                      ),
                    ),
                  ),
                ),
      
                bottom: PreferredSize(
                  preferredSize: const Size.fromHeight(90),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            SizedBox(
                              width: screenwidth*0.8,
                              height: 50,
                              child: TextField(
                                decoration: InputDecoration(
                                  prefixIcon: const Icon(Icons.search),
                                  hintText: "Search...",
                                  filled: true,
                                  fillColor: Colors.white,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),
                            ),
                              
                            SizedBox(width: 10),
                              
                            FaIcon(FontAwesomeIcons.qrcode),
                          ],
                        ),
                        TabBar(tabs: [
                          Tab(icon: SvgPicture.asset("assets/images/bag.svg",height: 26,width: 30,),text: "For You",),
                          Tab(icon: SvgPicture.asset("assets/images/dress.svg",height: 25,width: 30,),text: "Fashion",),
                          Tab(icon: SvgPicture.asset("assets/images/mobile.svg",height: 26,width: 30,),text: "Mobile",),
                          Tab(icon: SvgPicture.asset("assets/images/lipstick.svg",height: 26,width: 30,),text: "Beauty",),
                          Tab(icon: SvgPicture.asset("assets/images/laptop.svg",height: 26,width: 30,),text: "Electronics",),
                         ])
                      ],
                      
                    ),
                  ),
                ),
              ),
            ];
          },
      
          // BODY (scroll content)
          body: ListView.builder(
            itemCount: 30,
            itemBuilder: (context, index) {
              return ListTile(title: Text("Item $index"));
            },
          ),
        ),
      ),
    );
  }
}
