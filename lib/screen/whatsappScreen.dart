import 'package:flutter/material.dart';

class Whatsapp extends StatelessWidget {
  const Whatsapp({super.key});

  @override
  Widget build(BuildContext context) {
        double screenwidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
    final List<String> names = [ 
  'Me',
  'Alshifa Avodha',
  'Avodha Tutors',
  'Sunday School',
  'Flutter April',
  'Ameen',
  'Fathima',
  'Muhammed Shamil',
  'Nahla',
  'Rizwan',
  'Family Group',
  'College Friends',
  'Project Team',
  'Flutter Developers',
  'Cricket Club',
  'Anas',
  'Aisha',
  'Niyas',
  'Rahul',
  'Sneha',
  'Work Updates',
  'Classmates',
  'Best Friends',
  'Tech Talks',
  'Study Group',];
  final List<String> messages = [
  'Are you free today?',
  'I’ll call you later',
  'Thanks bro 👍',
  'Did you complete the assignment?',
  'Dinner is ready 🍽️',
  'New update released 🚀',
  'Where are you now?',
  'Good morning ☀️',
  'Let’s meet tomorrow',
  'Exam postponed 😄',
  'Send me the notes',
  'Project submission today',
  'Match at 5 PM 🏏',
  'Meeting at 3 PM',
  'On my way 🚶‍♂️',
  'I’m at home now',
  'Can you help me with this?',
  'New tech trends discussion',
  'Long time no see!',
  'Deadline extended',
  'Class starts at 10 AM',
  'Tomorrow’s plan confirmed',
  'Have you eaten? 🍲',
  'Drive safely 🚗',
  'Please check email',
];
List<Color> listcolor = [
  Colors.black,
  Colors.white,
  Colors.green,
  Colors.red,
  Colors.blue,
  Colors.orange,
  // Colors.purple,
  // Colors.pink,
  // Colors.yellow,
  // Colors.brown,
  // Colors.grey,
  // Colors.teal,
  // Colors.cyan,
  // Colors.indigo,
  // Colors.lime,
  // Colors.amber,
  // Colors.deepOrange,
  // Colors.deepPurple,
  // Colors.lightBlue,
  // Colors.lightGreen,
  // Colors.blueGrey,
  // Colors.black87,
  // Colors.black54,
  // Colors.white70,
  // Colors.white60,
];
final List<String> times = [
  '6:10 AM',
  '7:25 AM',
  '8:05 AM',
  '9:30 AM',
  '10:15 AM',
  '11:40 AM',
  '12:05 PM',
  '1:20 PM',
  '2:45 PM',
  '3:10 PM',
  '4:55 PM',
  '5:00 PM',
  '5:35 PM',
  '6:20 PM',
  '7:15 PM',
  '8:00 PM',
  '8:30 PM',
  '9:05 PM',
  '9:45 PM',
  '10:10 PM',
  '10:40 PM',
  '11:00 PM',
  '11:25 PM',
  '11:50 PM',
  '12:00 AM',
];
      return SafeArea(
        child: DefaultTabController(
          length: 5,
          child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            title: Text("WhatsApp",style: TextStyle(color: const Color.fromARGB(255, 33, 189, 38),
            fontSize: 30,fontWeight:FontWeight.bold),),
            actions: [
              Icon(Icons.currency_rupee),
              SizedBox(width:20 ),
              Icon(Icons.camera_alt),
              SizedBox(width:20 ),
              Icon(Icons.more_vert),
            ],
            bottom: PreferredSize(preferredSize: Size.fromHeight(120),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      hintText: "Ask Meta Ai or Search",
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30)
                      ),
                      
                    ),
                  ),
                  Container(
                height: 40,
                margin: EdgeInsets.only(top: 10, left: 0, right: 0),
                
                child: Padding(
                  padding:  EdgeInsets.only(left: screenwidth*0.1,right: screenwidth*0.1),
                  child: TabBar(
                    
                    dividerColor: Colors.transparent,
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicatorColor: const Color.fromARGB(255, 132, 248, 192),
                    isScrollable: true,
                    unselectedLabelColor: Colors.black,
                    splashBorderRadius: const BorderRadius.all(
                      Radius.circular(20),
                    ),
                    indicator: BoxDecoration(
                      color: const Color.fromARGB(255, 120, 243, 124),
                      border: Border.all(color: Colors.greenAccent),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    tabs: const [
                      Tab(
                        text: 'All',
                        
                      ),
                      Tab(text: 'Unread'),
                      Tab(
                        text: 'Favourites',
                      ),
                      Tab(
                        text: 'Groups',
                      ),
                      Tab(
                        text: 'Gallery',
                      ),
                    ],
                  ),
                ),
              ),
                ],
              ),
            ),),
          ),
          
          body: TabBarView(
            children:[ ListView.builder(
              itemCount: names.length,
              itemBuilder: (context, index) {
               return Padding(
                 padding: const EdgeInsets.all(8.0),
                
                 child: ListTile(
                  leading: CircleAvatar(
                    radius: 30,
                    backgroundColor: listcolor[index%listcolor.length],
                    child: Icon(Icons.person),
                  ),
                     title: Text(names[index],  
                     style: TextStyle(
                      fontWeight: FontWeight.w700
                     ) ,), 
                     subtitle: Text(messages[index]),
                     trailing: Text(times[index]),
                 ),
               );
            },),
            // UPDATES TAB
        const Center(
          child: Text(
            "Updates Page",
          ),
        ),

        // CALLS TAB
        const Center(
          child: Text(
            "Calls Page",
          ),
        ),

        // GROUPS TAB
        const Center(
          child: Text(
            "Groups Page",
          ),
        ),
        const Center(
          child: Text(
            "Gallery Page",
          ),
        ),
            ]
          ),
          
          floatingActionButton: FloatingActionButton(onPressed: (){},
          child: Icon(Icons.add),
          backgroundColor: Colors.amber,),

            bottomNavigationBar: BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.white,
        items:  <BottomNavigationBarItem>[
          BottomNavigationBarItem( icon: Icon(Icons.message),label: 'Chats',),
          BottomNavigationBarItem(icon: Icon(Icons.circle_outlined), label: 'Updates'),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Communities'),
          BottomNavigationBarItem(icon: Icon(Icons.call), label: 'Calls'),
        ],
        
      ),

              ),
        ),
      );
  }
}