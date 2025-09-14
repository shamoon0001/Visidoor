import 'package:flutter/material.dart';
import 'add.dart'; // Import the new Add Member page

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('VisiDoor'),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: Icon(Icons.notifications),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("No new notifications.")),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.qr_code),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("QR Code Scanner Coming Soon!")),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildApartmentCard(context),
            SizedBox(height: 20),
            _buildCommunityCard(),
            SizedBox(height: 20),
            Text(
              "Call Logs",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Expanded(
              child: ListView(
                children: [
                  _callLogItem("Owner1", "01:00 PM", "DeliveryBoy"),
                  _callLogItem("Owner2", "12:47 PM", "Relative"),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Discover'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
        selectedItemColor: Colors.blue,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Add New Feature Coming Soon!")),
          );
        },
        backgroundColor: Colors.blue,
        child: Icon(Icons.add),
      ),
    );
  }

  Widget _buildApartmentCard(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 4,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Apartment 103", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.fiber_manual_record, color: Colors.green, size: 12),
                SizedBox(width: 5),
                Text("Call Logs", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
              ],
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _featureButton(context, Icons.qr_code, "Download QR"),
                _featureButton(context, Icons.person_add, "Add Member"),
                _featureButton(context, Icons.call, "Intercom"),
                _featureButton(context, Icons.more_horiz, "More"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _featureButton(BuildContext context, IconData icon, String label) {
    return GestureDetector(
      onTap: () {
        if (label == "More") {
          showMoreOptions(context);
        } else if (label == "Add Member") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddMemberPage()), // Open Add Member Page
          );
        }
      },
      child: Column(
        children: [
          Icon(icon, color: Colors.blue, size: 30),
          SizedBox(height: 5),
          Text(label, style: TextStyle(color: Colors.black54, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildCommunityCard() {
    return Card(
      color: Colors.amber[100],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(Icons.groups, color: Colors.orange),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                "We trust you're enjoying a seamless and enriched experience with us",
                style: TextStyle(fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _callLogItem(String name, String time, String location) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.blue,
          child: Icon(Icons.person, color: Colors.white),
        ),
        title: Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("$time • $location"),
      ),
    );
  }

  void showMoreOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Wrap(
            spacing: 20,
            runSpacing: 15,
            children: [
              _moreOption(Icons.qr_code, "Download QR Kit"),
              _moreOption(Icons.person_add, "Add Member"),
              _moreOption(Icons.verified, "Activate QR Code"),
              _moreOption(Icons.edit, "Edit Address"),
              _moreOption(Icons.toggle_on, "Online Mode"),
              _moreOption(Icons.delete, "Delete Address"),
              _moreOption(Icons.call, "Intercom"),
            ],
          ),
        );
      },
    );
  }

  Widget _moreOption(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.black54, size: 30),
        SizedBox(height: 5),
        Text(label, style: TextStyle(color: Colors.black87, fontSize: 14)),
      ],
    );
  }
}