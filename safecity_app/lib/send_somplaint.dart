// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:safecity_app/view_complaint.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// import 'home.dart';
//
// void main() {
//   runApp(const SendComplaint());
// }
//
// class SendComplaint extends StatelessWidget {
//   const SendComplaint({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Send Complaint',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       home: const SendComplaintPage(title: 'Send Complaint'),
//     );
//   }
// }
//
// class SendComplaintPage extends StatefulWidget {
//   const SendComplaintPage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<SendComplaintPage> createState() => _SendComplaintPageState();
// }
//
// class _SendComplaintPageState extends State<SendComplaintPage> {
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//
//   final TextEditingController _titleController = TextEditingController();
//   final TextEditingController _descriptionController = TextEditingController();
//   final TextEditingController _locationController = TextEditingController();
//   final TextEditingController _crimeTypeController = TextEditingController();
//
//   bool _isLoading = false;
//
//   Future<void> _sendData() async {
//     if (!_formKey.currentState!.validate()) {
//       Fluttertoast.showToast(msg: "Please fix the errors");
//       return;
//     }
//
//     setState(() => _isLoading = true);
//
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String? url = sh.getString('url');
//       String lid = sh.getString('lid') ?? '';
//
//       if (url == null) {
//         Fluttertoast.showToast(msg: "Server URL not found");
//         return;
//       }
//
//       final uri = Uri.parse('$url/send_complaint/');
//       var request = http.MultipartRequest('POST', uri);
//
//       request.fields['title'] = _titleController.text.trim();
//       request.fields['description'] = _descriptionController.text.trim();
//       request.fields['location'] = _locationController.text.trim();
//       request.fields['crime_type'] = _crimeTypeController.text.trim();
//       request.fields['lid'] = lid;
//
//       var response = await request.send();
//       var respStr = await response.stream.bytesToString();
//       var data = jsonDecode(respStr);
//
//       if (response.statusCode == 200 && data['status'] == 'ok') {
//         Fluttertoast.showToast(msg: "Complaint submitted successfully");
//         _clearForm();
//
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const HomePage()),
//         );
//       } else {
//         Fluttertoast.showToast(
//           msg: data['message'] ?? 'Submission failed',
//         );
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: "Error: $e");
//     } finally {
//       setState(() => _isLoading = false);
//     }
//   }
//
//   void _clearForm() {
//     _titleController.clear();
//     _descriptionController.clear();
//     _locationController.clear();
//     _crimeTypeController.clear();
//   }
//
//   InputDecoration _inputDecoration(String label, IconData icon) {
//     return InputDecoration(
//       labelText: label,
//       border: const OutlineInputBorder(),
//       prefixIcon: Icon(icon),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const HomePage()),
//         );
//         return false;
//       },
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text(widget.title),
//           centerTitle: true,
//         ),
//         body: _isLoading
//             ? const Center(child: CircularProgressIndicator())
//             : SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               children: [
//                 TextFormField(
//                   controller: _titleController,
//                   decoration:
//                   _inputDecoration('Complaint Title', Icons.report),
//                   validator: (v) =>
//                   v!.trim().length < 2 ? 'Enter valid title' : null,
//                 ),
//                 const SizedBox(height: 15),
//
//                 TextFormField(
//                   controller: _descriptionController,
//                   maxLines: 3,
//                   decoration: _inputDecoration(
//                       'Description', Icons.description),
//                   validator: (v) => v!.trim().length < 2
//                       ? 'Enter valid description'
//                       : null,
//                 ),
//                 const SizedBox(height: 15),
//
//                 TextFormField(
//                   controller: _locationController,
//                   decoration:
//                   _inputDecoration('Location', Icons.location_on),
//                   validator: (v) =>
//                   v!.trim().length < 2 ? 'Enter location' : null,
//                 ),
//                 const SizedBox(height: 15),
//
//                 TextFormField(
//                   controller: _crimeTypeController,
//                   decoration: _inputDecoration(
//                       'Crime Type', Icons.warning),
//                   validator: (v) =>
//                   v!.trim().length < 2 ? 'Enter crime type' : null,
//                 ),
//                 const SizedBox(height: 30),
//
//                 SizedBox(
//                   width: double.infinity,
//                   height: 50,
//                   child: ElevatedButton(
//                     onPressed: _sendData,
//                     child: const Text(
//                       'Submit Complaint',
//                       style: TextStyle(fontSize: 16),
//                     ),
//                   ),
//                 ),
//             ElevatedButton(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => ViewcomplaintPage(title: '')),
//                     );
//                   },
//                   child: const Text('View Send Complaints'),
//                   style: ElevatedButton.styleFrom(
//                     minimumSize: const Size.fromHeight(50),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   @override
//   void dispose() {
//     _titleController.dispose();
//     _descriptionController.dispose();
//     _locationController.dispose();
//     _crimeTypeController.dispose();
//     super.dispose();
//   }
// }



import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class SendComplaintPage extends StatefulWidget {
  const SendComplaintPage({super.key});

  @override
  State<SendComplaintPage> createState() => _SendComplaintPageState();
}

class _SendComplaintPageState extends State<SendComplaintPage> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final locationController = TextEditingController();

  bool isLoading = false;

  Future<void> submitComplaint() async {
    final prefs = await SharedPreferences.getInstance();

    final url = prefs.getString('url'); // saved in IP page
    final lidStr = prefs.getString('lid');

    if (url == null || lidStr == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login again")),
      );
      return;
    }

    final lid = int.tryParse(lidStr);
    if (lid == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid user")),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      print("📤 Sending complaint...");

      final response = await http
          .post(
        Uri.parse("$url/send_complaint/"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "lid": lid,
          "title": titleController.text.trim(),
          "description": descriptionController.text.trim(),
          "location": locationController.text.trim(),
        }),
      )
          .timeout(const Duration(seconds: 15));

      print("📥 STATUS: ${response.statusCode}");
      print("📥 BODY: ${response.body}");

      setState(() => isLoading = false);

      final data = jsonDecode(response.body);

      if (data["status"] == "ok") {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text("Complaint Submitted"),
            content: Text(
              "Crime Type: ${data['crime_type']}\n"
                  "Risk Score: ${data['risk_score']}",
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  titleController.clear();
                  descriptionController.clear();
                  locationController.clear();
                },
                child: const Text("OK"),
              )
            ],
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(data["message"])),
        );
      }
    } catch (e) {
      setState(() => isLoading = false);
      print("❌ ERROR: $e");

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Connection error")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Send Complaint")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Title"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: descriptionController,
              maxLines: 4,
              decoration: const InputDecoration(labelText: "Description"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: locationController,
              decoration: const InputDecoration(labelText: "Location"),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: isLoading ? null : submitComplaint,
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("SUBMIT"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


