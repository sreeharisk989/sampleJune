import 'package:demo/facebook/facebookHome.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class FacebookPage extends StatefulWidget {
  const FacebookPage({super.key});

  @override
  State<FacebookPage> createState() => _FacebookPageState();
}

class _FacebookPageState extends State<FacebookPage> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: NestedScrollView(headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
               backgroundColor: Colors.white,
                floating: false,
                pinned: false,
                elevation: 0,

                title: const Text(
                  "facebook",
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 30,
                    color: Color.fromARGB(255, 24, 119, 242),
                  ),
                ),
                 actions: const [
                  Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        FaIcon(FontAwesomeIcons.squarePlus),
                        SizedBox(width: 20),
                        FaIcon(FontAwesomeIcons.magnifyingGlass),
                        SizedBox(width: 20),
                        FaIcon(FontAwesomeIcons.facebookMessenger),
                      ],
                    ),
                  ),
                ],
                bottom: const TabBar(
                  labelColor: Color.fromARGB(255, 24, 119, 242),
                  indicatorColor: Color.fromARGB(255, 24, 119, 242),
                  tabs: [
                    Tab(icon: FaIcon(FontAwesomeIcons.house)),
                    Tab(icon: FaIcon(FontAwesomeIcons.clapperboard)),
                    Tab(icon: FaIcon(FontAwesomeIcons.store)),
                    Tab(icon: FaIcon(FontAwesomeIcons.gamepad)),
                    Tab(icon: FaIcon(FontAwesomeIcons.bell)),
                    Tab(icon: FaIcon(FontAwesomeIcons.house)),
                  ],
                ),
            )
          ];
        }, body: TabBarView(
          children: [
            FacebookHome(),
            Center(child: Text("Home")),
            Center(child: Text("Home")),
            Center(child: Text("Home")),
            Center(child: Text("Home")),
            Center(child: Text("Home")),
          ]
          ),)
        
         
        
      
          
      ),
    );
  }
}
