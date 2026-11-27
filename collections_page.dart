import 'package:flutter/material.dart';

class CollectionsPage extends StatefulWidget {
  const CollectionsPage({super.key});

  @override
  State<CollectionsPage> createState() => _CollectionsPageState();
}

class _CollectionsPageState extends State<CollectionsPage> {
  int currentIndex = 0;

  final controller = PageController(viewportFraction: 0.75);

  final List<Map<String, String>> items = [
    {
      'title': 'Bronze Vessel',
      'description': 'Description 1',
      'image': 'assets/landscape.jpg',
    },
    {
      'title': 'Porcelain Vase',
      'description': 'Description 2',
      'image': 'assets/landscape.jpg',
    },
    {
      'title': 'Jade Sculpture',
      'description': 'Description 3',
      'image': 'assets/landscape.jpg',
    },
    {
      'title': 'Ancient Painting',
      'description': 'Description 4',
      'image': 'assets/landscape.jpg',
    },
    {
      'title': 'Golden Ornament',
      'description': 'Description 5',
      'image': 'assets/landscape.jpg',
    },
  ];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFF101C18),
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          Text(
            'Not to be missed',
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
            ),
          ),

          Expanded(
            child: PageView.builder(
              controller: controller,
              itemCount: items.length,
              onPageChanged: (index) {
                setState(() {
                  currentIndex = index;
                });
              },
              itemBuilder: (context, index) {
                return Image.asset(
                  items[index]['image']!,
                  fit: BoxFit.contain,
                );
              },
            ),
          ),

          Text(
            items[currentIndex]['title']!,
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
            ),
          ),

          SizedBox(height: 10),

          Text(
            items[currentIndex]['description']!,
            style: TextStyle(color: Colors.grey),
          ),

          SizedBox(height: 20),

          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: BorderSide(color: Colors.white),
            ),
            child: Text('Learn more'),
          ),
        ],
      ),
    );
  }
}
