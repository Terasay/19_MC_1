import 'package:flutter/material.dart';
import 'home_page.dart';
import 'visiting_page.dart';

class MuseumPage extends StatefulWidget {
  const MuseumPage({super.key});

  @override
  State<MuseumPage> createState() => _MuseumPageState();
}

class _MuseumPageState extends State<MuseumPage> {
  final PageController _pageController = PageController();
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.language)),
          VerticalDivider(color: Colors.white),
          IconButton(onPressed: () {}, icon: Icon(Icons.person_outline))
        ],
      ),
      drawer: Drawer(
        child: Column(
          children: [
            IconButton(onPressed: () {
              Navigator.pop(context);
            }, icon: Icon(Icons.close)),
            ListTile(
              title: Text('HomePage'),
              onTap: () {
                Navigator.pop(context);
                _pageController.animateToPage(0, duration: Duration(milliseconds: 500), curve: Curves.easeInOut);
              },
            ),
            ListTile(
              title: Text('Second Page'),
              onTap: () {
                Navigator.pop(context);
                _pageController.animateToPage(1, duration: Duration(milliseconds: 500), curve: Curves.easeInOut);
              },
            ),
            ListTile(
              title: Text('third page'),
              onTap: () {
                Navigator.pop(context);
                _pageController.animateToPage(2, duration: Duration(milliseconds: 500), curve: Curves.easeInOut);
              },
            ),
            ListTile(
              title: Text('fourth page'),
              onTap: () {
                Navigator.pop(context);
                _pageController.animateToPage(3, duration: Duration(milliseconds: 500), curve: Curves.easeInOut);
              },
            ),
            ListTile(
              title: Text('fifth page'),
              onTap: () {
                Navigator.pop(context);
                _pageController.animateToPage(4, duration: Duration(milliseconds: 500), curve: Curves.easeInOut);
              },
            ),
          ],
        ),
      ),
      backgroundColor: Colors.black,
      body: PageView(
        controller: _pageController,
        scrollDirection: Axis.vertical,
        children: [
          HomePage(pageController: _pageController),
          Container(
            color: Colors.cyan,
            margin: EdgeInsets.only(bottom: 10),
            child: Center(
              child: Text('Page 2'),
            ),
          ),
          VisitingPage(),
          Container(
            color: Colors.deepOrange,
            margin: EdgeInsets.only(bottom: 10),
            child: Center(
              child: Text('Page 4'),
            ),
          ),
          Container(
            color: Colors.black,
            margin: EdgeInsets.only(bottom: 10),
            child: Center(
              child: Text('Page 5'),
            ),
          ),
        ],
      ),
    );
  }
}
