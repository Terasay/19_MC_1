import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final PageController pageController;

  const HomePage({
    super.key,
    required this.pageController,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFF101C18),
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Experience',
            style: TextStyle(color: Colors.white, fontSize: 40),
          ),
          Text(
            'The',
            style: TextStyle(color: Colors.white, fontSize: 40),
          ),
          Text(
            'Romantic',
            style: TextStyle(color: Colors.white, fontSize: 40),
          ),
          Text(
            'Culture',
            style: TextStyle(color: Colors.white, fontSize: 40),
          ),
          SizedBox(height: 200),
          Center(
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                backgroundColor: Colors.transparent,
                foregroundColor: Colors.white,
                side: BorderSide(color: Colors.white)
              ),
              onPressed: () {
                pageController.animateToPage(1, duration: Duration(milliseconds: 500), curve: Curves.easeInOut);
              },
              child: Text('Scroll to see more', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500, color: Colors.white))
            ),
          ),
        ],
      ),
    );
  }
}
