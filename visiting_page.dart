import 'package:flutter/material.dart';

class VisitingPage extends StatelessWidget {
  const VisitingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFF101C18),
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Visiting Information', style: TextStyle(fontSize: 30, color: Colors.white)),
          SizedBox(
            height: 15,
          ),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Color(0xFF2B4037),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Opening Hours', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                SizedBox(height: 5),
                Text('8:30-18:00', style: TextStyle(color: Colors.grey, fontSize: 10)),
                SizedBox(height: 20),
                Text('Last admission time', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                SizedBox(height: 5),
                Text('17:00', style: TextStyle(color: Colors.grey, fontSize: 10))
              ],
            ),
          ),
          SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Color(0xFF2B4037),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Ticket Reservation', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                Text('Admiss............................', style: TextStyle(color: Colors.grey, fontSize: 10)),
                Text('Admiss............................', style: TextStyle(color: Colors.grey, fontSize: 10)),
              ],
            ),
          ),
          Row(
            children: [
              Text('Transportation Routes', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              Spacer(),
              IconButton(onPressed: () {}, color: Colors.white, icon: Icon(Icons.my_location)),
            ],
          ),
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                InteractiveViewer(
                  minScale: 1,
                  maxScale: 4,
                  child: Image.asset('assets/landscape.jpg', fit: BoxFit.cover)
                ),
                IgnorePointer(
                  child: Center(
                    child: Icon(Icons.location_on, color: Colors.red, size: 40),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
