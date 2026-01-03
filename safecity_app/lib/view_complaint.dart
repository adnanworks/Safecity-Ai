import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:safecity_app/home.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const Viewcomplaint());
}

class Viewcomplaint extends StatelessWidget {
  const Viewcomplaint({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ViewcomplaintPage(title: 'View Complaint'),
    );
  }
}

class ViewcomplaintPage extends StatefulWidget {
  const ViewcomplaintPage({super.key, required this.title});
  final String title;

  @override
  State<ViewcomplaintPage> createState() => ViewcomplaintPageState();
}

class ViewcomplaintPageState extends State<ViewcomplaintPage> {
  List<Map<String, dynamic>> users = [];

  @override
  void initState() {
    super.initState();
    viewUsers();
  }

  Future<void> viewUsers() async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url') ?? '';
      String lid = sh.getString('lid') ?? '';

      String apiUrl = '$urls/user_viewcomplaint/';
      var response = await http.post(Uri.parse(apiUrl), body: {
        'lid':lid
      });
      var jsonData = json.decode(response.body);

      if (jsonData['status'] == 'ok') {
        List<Map<String, dynamic>> tempList = [];
        for (var item in jsonData['data']) {
          tempList.add({
            'id': item['id'].toString(),
            'title': item['title'].toString(),
            'description': item['description'].toString(),
            'location': item['location'].toString(),
            'date': item['date'].toString(),
            'crime_type': item['crime_type'].toString(),
            'reply': item['reply'].toString(),


          });
        }
        setState(() {
          users = tempList;
        });
      }
    } catch (e) {
      print("Error fetching Complaints: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.title),
          centerTitle: true,
        ),
        body: users.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
          shrinkWrap: true,
          physics: const BouncingScrollPhysics(),
          itemCount: users.length,
          itemBuilder: (context, index) {
            final user = users[index];
            return Card(
              margin: const EdgeInsets.all(10),
              elevation: 5,
              child: ListTile(
                title: Text("Complaint: ${
                    user['title']}",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Date : ${user['date']}"),
                    Text("description : ${user['description']}"),
                    Text("location : ${user['location']}"),
                    Text("crime_type : ${user['crime_type']}"),
                    Text("reply : ${user['reply']}"),



                  ],


                ),


              ),

            );
          },
        ),
      ),
    );
  }
}