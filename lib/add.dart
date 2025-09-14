import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'dart:async';

class AddMemberPage extends StatefulWidget {
  @override
  _AddMemberPageState createState() => _AddMemberPageState();
}

class _AddMemberPageState extends State<AddMemberPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  String? selectedRelationship;
  bool showSendOtp = false;
  bool showOtpField = false;
  int otpTimer = 30;
  Timer? _timer;

  List<String> relationships = ["Spouse", "Son", "Daughter", "Friend", "Parents", "Others"];

  void startOtpTimer() {
    setState(() {
      otpTimer = 30;
    });
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (otpTimer == 1) {
        timer.cancel();
        setState(() {});
      } else {
        setState(() {
          otpTimer--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Member"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildTextField(nameController, "Full Name", Icons.person),
            _buildDropdownField(),
            _buildPhoneField(),
            if (showSendOtp) _buildSendOtpButton(),
            if (showOtpField) _buildOtpField(),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: showOtpField ? () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Member Added Successfully!")),
                );
                Navigator.pop(context);
              } : null,
              child: Text("Add Member",style: TextStyle(color:Colors.white)),
              style: ElevatedButton.styleFrom(
                backgroundColor: showOtpField ? Colors.blue: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, IconData icon) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(),
        ),
      ),
    );
  }

  Widget _buildDropdownField() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: DropdownButtonFormField<String>(
        value: selectedRelationship,
        hint: Text("Select Relationship"),
        items: relationships.map((relation) {
          return DropdownMenuItem<String>(
            value: relation,
            child: Text(relation),
          );
        }).toList(),
        onChanged: (value) {
          setState(() {
            selectedRelationship = value;
          });
        },
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.family_restroom),
          border: OutlineInputBorder(),
        ),
      ),
    );
  }

  Widget _buildPhoneField() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: TextField(
        controller: phoneController,
        keyboardType: TextInputType.number,
        maxLength: 10, // Restricting input to 10 digits
        onChanged: (value) {
          if (value.length == 10) {
            setState(() {
              showSendOtp = true;
            });
          } else {
            setState(() {
              showSendOtp = false;
              showOtpField = false;
            });
          }
        },
        decoration: InputDecoration(
          labelText: "Phone Number",
          prefixIcon: Icon(Icons.phone),
          border: OutlineInputBorder(),
          counterText: "", // Hides character count below the field
        ),
      ),
    );
  }

  Widget _buildSendOtpButton() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: ElevatedButton(
        onPressed: () {
          setState(() {
            showOtpField = true;
            startOtpTimer();
          });
        },
        child: Text("Send OTP",style: TextStyle(color:Colors.white)),
        style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
      ),
    );
  }

  Widget _buildOtpField() {
    return Column(
      children: [
        SizedBox(height: 10),
        Pinput(
          length: 6,
          showCursor: true,
          onCompleted: (pin) {
            print("Entered OTP: $pin");
          },
        ),
        SizedBox(height: 10),
        otpTimer > 1
            ? Text("Resend OTP in $otpTimer sec", style: TextStyle(color: Colors.grey))
            : TextButton(
          onPressed: () {
            startOtpTimer();
          },
          child: Text("Resend OTP", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }
}