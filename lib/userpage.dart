import 'dart:convert';

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Reg extends StatefulWidget {
  const Reg({super.key});

  @override
  State<Reg> createState() => _RegState();
}

class _RegState extends State<Reg> {
  final TextEditingController namecontroller = TextEditingController();
  final TextEditingController Phonecontroller = TextEditingController();
  final TextEditingController Emailcontroller = TextEditingController();
  final TextEditingController Passwordcontroller = TextEditingController();
  final TextEditingController Addresscontroller = TextEditingController();

  Future<void> register() async {
    const url =
        'https://srishticampus.tech/bloodconnect/viavita_api/customer_reg.php';

    final body = {
      'name': namecontroller.text,
      'gender': selectedgender,
      'phone_number': Phonecontroller.text,
      'email': Emailcontroller.text,
      'address': Passwordcontroller.text,
      'password': Passwordcontroller.text,
    };

    try {
      final response = await http.post(Uri.parse(url), body: body);
      final jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData['success'] == true) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Color.fromARGB(255, 23, 77, 25),
              content: Text(
                'Registration Successful!',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
          
        } else {
          _showErrorSnackBar(
            'Registration failed: ${jsonData['message'] ?? 'Unknown error'}',
          );
        }
      } else {
        _showErrorSnackBar('Server error: ${response.statusCode}');
      }
    } catch (error) {
      _showErrorSnackBar('An error occurred: $error');
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.yellow[700],
        content: Text(
          message,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        duration: const Duration(seconds: 4),
      ),
    );
  }

  String _username = "";
  String _phonenumber = "";
  String _Email = "";
  String _password = "";
  String _Address = "";
  String _Gender = "";
  String? selectedgender;

  final _formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'User details',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formkey,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                TextFormField(
                  controller: namecontroller,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    label: Text("Name"),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "please enter name";
                    }

                    return null;
                  },
                  onSaved: (value) {
                    _username = value!;
                  },
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Text('Gender:'),
                    Radio<String>(
                      activeColor: Colors.yellow,
                      value: 'Female',
                      groupValue: selectedgender,
                      onChanged: (val) => setState(() => selectedgender = val),
                    ),
                    Text('Female'),
                    Radio<String>(
                      activeColor: Colors.yellow,
                      value: 'Male',
                      groupValue: selectedgender,
                      onChanged: (val) => setState(() => selectedgender = val),
                    ),
                    Text('Male'),
                    Radio<String>(
                      activeColor: Colors.yellow,
                      value: 'Others',
                      groupValue: selectedgender,
                      onChanged: (val) => setState(() => selectedgender = val),
                    ),
                    Text('Others'),
                  ],
                ),
                TextFormField(
                  controller: Phonecontroller,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    label: Text("Phone number"),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "please enter valid phonenumber";
                    }
                    if (!RegExp(r'^(?:\+91|0)?[6-9]\d{9}$').hasMatch(value)) {
                      return "Numbers only";
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _phonenumber = value!;
                  },
                ),
                SizedBox(height: 7),
                TextFormField(
                  controller: Emailcontroller,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    label: Text("Email"),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "please enter email ID";
                    }
                    if (!RegExp(
                      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                    ).hasMatch(value)) {
                      return "enter valid  email id";
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _Email = value!;
                  },
                ),
                SizedBox(height: 7),
                TextFormField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    label: Text("Address"),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "please enter your address";
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _username = value!;
                  },
                ),
                SizedBox(height: 7),
                TextFormField(
                  controller: Passwordcontroller,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    label: Text("Password"),
                  ),
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "please enter Password";
                    }
                    if (!RegExp(
                      r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$',
                    ).hasMatch(value)) {
                      return "enter correct password";
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _password = value!;
                  },
                ),
                SizedBox(height: 7),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
                  onPressed: () {
                    if (_formkey.currentState!.validate()) {}
                    register();
                  },
                  child: Text("Submit", style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
