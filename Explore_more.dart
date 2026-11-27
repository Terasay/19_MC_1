import 'package:flutter/material.dart';

class ExploreMorePage extends StatelessWidget {
  const ExploreMorePage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      'Products',
      'Culture',
      'History',
      'Museum',
      'Art',
    ];

    return Container(
      color: Color(0xFF101C18),
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Explore More',
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
            ),
          ),

          SizedBox(height: 20),

          Expanded(
            child: GridView.builder(
              scrollDirection: Axis.horizontal,

              gridDelegate:
                  SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                mainAxisExtent: 180,
              ),

              itemCount: items.length,

              itemBuilder: (context, index) {
                return Container(
                  padding: EdgeInsets.all(15),
                  alignment: Alignment.bottomLeft,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                      image: AssetImage('assets/landscape.jpg'),
                      fit: BoxFit.cover,
                    ),
                  ),

                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        items[index],
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        'Description',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
