import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'otp.dart';

void main() {
  runApp(SignupApp());
}

class SignupApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SignupPage(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
    );
  }
}

class SignupPage extends StatefulWidget {
  @override
  _SignupPageState createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _address1Controller = TextEditingController();
  final TextEditingController _address2Controller = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _pincodeController = TextEditingController();
  final TextEditingController _propertyTypeController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  String? _selectedState;
  String? _csrfToken; // Store CSRF Token
  bool _passwordVisible = false;
  bool _confirmPasswordVisible = false;

  final List<String> _states = [
    "Andhra Pradesh", "Arunachal Pradesh", "Assam", "Bihar", "Chhattisgarh",
    "Goa", "Gujarat", "Haryana", "Himachal Pradesh", "Jharkhand",
    "Karnataka", "Kerala", "Madhya Pradesh", "Maharashtra", "Manipur",
    "Meghalaya", "Mizoram", "Nagaland", "Odisha", "Punjab",
    "Rajasthan", "Sikkim", "Tamil Nadu", "Telangana", "Tripura",
    "Uttar Pradesh", "Uttarakhand", "West Bengal"
  ];

  @override
  void initState() {
    super.initState();
    _fetchCsrfToken();
  }

  Future<void> _fetchCsrfToken() async {
    try {
      final response = await http.get(
        Uri.parse("http://192.168.189.238:8000/api/csrf/"),
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        setState(() {
          _csrfToken = jsonResponse["csrf_token"];
        });
      } else {
        print("Failed to fetch CSRF token");
      }
    } catch (e) {
      print("Error fetching CSRF token: $e");
    }
  }

  Future<void> _signup() async {
    if (_formKey.currentState!.validate()) {
      if (_selectedState == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Please select a state")),
        );
        return;
      }

      final Map<String, dynamic> data = {
        "name": _nameController.text,
        "address1": _address1Controller.text,
        "address2": _address2Controller.text,
        "city": _cityController.text,
        "state": _selectedState ?? "",
        "pincode": _pincodeController.text,
        "property_type": _propertyTypeController.text,
        "phone_number": _phoneController.text,
        "password": _passwordController.text,
      };

      try {
        final response = await http.post(
          Uri.parse("http://192.168.189.238:8000/api/signup/"),
          headers: {
            "Content-Type": "application/json",
            "X-CSRFToken": _csrfToken ?? "", // Include CSRF Token
          },
          body: jsonEncode(data),
        );

        if (response.statusCode == 201) {
          Navigator.push(context, MaterialPageRoute(builder: (context) => OtpScreen()));
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Signup failed: ${response.body}")),
          );
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Network error: $e")),
        );
      }
    }
  }

  Widget _buildDropdown() {
    return Column(
      children: [
        DropdownButtonFormField(
          decoration: InputDecoration(
            labelText: "State",
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
          value: _selectedState,
          items: _states.map((state) {
            return DropdownMenuItem(value: state, child: Text(state));
          }).toList(),
          onChanged: (value) {
            setState(() {
              _selectedState = value as String?;
            });
          },
        ),
        SizedBox(height: 20),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(title: Text("Signup Page"), backgroundColor: Colors.blue),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Create Account', textAlign: TextAlign.center, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.blue[800])),
              SizedBox(height: 30),
              _buildTextField(_nameController, "Name"),
              _buildTextField(_address1Controller, "Address Line 1"),
              _buildTextField(_address2Controller, "Address Line 2"),
              _buildTextField(_cityController, "City"),
              _buildDropdown(),
              _buildTextField(_pincodeController, "Pincode", keyboardType: TextInputType.number),
              _buildTextField(_propertyTypeController, "Property Type"),
              _buildPasswordField(_passwordController, "Password", isConfirm: false),
              _buildPasswordField(_confirmPasswordController, "Confirm Password", isConfirm: true),
              _buildTextField(_phoneController, "Phone Number", keyboardType: TextInputType.phone),
              SizedBox(height: 30),
              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton(
                  onPressed: _signup,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[800],
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                  ),
                  child: Text("Proceed", style: TextStyle(fontSize: 18, color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, {TextInputType keyboardType = TextInputType.text}) {
    return Column(
      children: [
        TextFormField(
          controller: controller,
          decoration: InputDecoration(
            labelText: label,
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
          keyboardType: keyboardType,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "$label is required";
            }
            return null;
          },
        ),
        SizedBox(height: 20),
      ],
    );
  }

  Widget _buildPasswordField(TextEditingController controller, String label, {required bool isConfirm}) {
    return Column(
      children: [
        TextFormField(
          controller: controller,
          obscureText: isConfirm ? _confirmPasswordVisible : _passwordVisible,
          decoration: InputDecoration(
            labelText: label,
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            suffixIcon: IconButton(
              icon: Icon(isConfirm ? (_confirmPasswordVisible ? Icons.visibility : Icons.visibility_off)
                  : (_passwordVisible ? Icons.visibility : Icons.visibility_off)),
              onPressed: () {
                setState(() {
                  if (isConfirm) {
                    _confirmPasswordVisible = !_confirmPasswordVisible;
                  } else {
                    _passwordVisible = !_passwordVisible;
                  }
                });
              },
            ),
          ),
        ),
        SizedBox(height: 20),
      ],
    );
  }
}
