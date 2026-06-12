import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';



class StaggeredUi extends StatelessWidget {
  const StaggeredUi({super.key});

  final List<String> titles = const [
    "HILL",
    "SNOW",
    "SEA",
    "SWANS",
    "ROSE",
    "BIRD",
    "BUTTERFLY",
    "Randy",
    "Reed",
    "Larry",
    "Barnes",
    "Lois",
    "Wilson",
    "Jesse",
  ];

  final List<String> images = const [
    "https://images.unsplash.com/photo-1533048324814-79b0a31982f1?auto=format&fit=crop&w=468&q=80",
    "https://images.unsplash.com/photo-1545310834-cd6a8a0884b8?auto=format&fit=crop&w=1170&q=80",
    "https://images.unsplash.com/photo-1470107355970-2ace9f20ab15?auto=format&fit=crop&w=1170&q=80",
    "https://images.unsplash.com/photo-1526336179256-1347bdb255ee?auto=format&fit=crop&w=388&q=80",
    "https://images.unsplash.com/photo-1532433364291-dea3cc945cbb?auto=format&fit=crop&w=2070&q=80",
    "https://images.unsplash.com/photo-1550103685-da83caf1f0c8?auto=format&fit=crop&w=1170&q=80",
    "https://images.unsplash.com/photo-1512888482612-b5c7c4344c1d?auto=format&fit=crop&w=1782&q=80",
    "https://images.unsplash.com/photo-1549777501-5656651fd109?auto=format&fit=crop&w=774&q=80",
    "https://images.unsplash.com/photo-1494137269338-d36b0f687715?auto=format&fit=crop&w=1170&q=80",
    "https://images.unsplash.com/photo-1533048324814-79b0a31982f1?auto=format&fit=crop&w=468&q=80",
    "https://images.unsplash.com/photo-1545310834-cd6a8a0884b8?auto=format&fit=crop&w=1170&q=80",
    "https://images.unsplash.com/photo-1470107355970-2ace9f20ab15?auto=format&fit=crop&w=1170&q=80",
    "https://images.unsplash.com/photo-1526336179256-1347bdb255ee?auto=format&fit=crop&w=388&q=80",
    "https://images.unsplash.com/photo-1532433364291-dea3cc945cbb?auto=format&fit=crop&w=2070&q=80",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: AppBar(
          backgroundColor: Colors.orange,
          elevation: 0,
          title: Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Card Base Features',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Masonry Grid View',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
                CircleAvatar(
                  radius: 16,
                  backgroundImage: const NetworkImage(
                    "https://images.unsplash.com/photo-1512888482612-b5c7c4344c1d?auto=format&fit=crop&w=1782&q=80",
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Container(
        color: Colors.grey.shade300,
        padding: const EdgeInsets.all(8),
        child: MasonryGridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          itemCount: images.length,
          itemBuilder: (context, index) {
            return Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(10),
                    ),
                    child: Image.network(
                      images[index],
                      fit: BoxFit.cover,
                      height: index % 3 == 0 ? 220 : 140,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
                    child: Text(
                      titles[index],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 152, 171, 9),
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(16, 0, 16, 12),
                    child: Text(
                      'Details...',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}