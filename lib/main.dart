import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cats App',
      home: CatsPage(),
    );
  }
}

class CatsPage extends StatefulWidget {
  @override
  _CatsPageState createState() => _CatsPageState();
}

class _CatsPageState extends State<CatsPage> {
  List<String> catUrls = [];

  @override
  void initState() {
    super.initState();
    fetchCats();
  }

  Future<void> fetchCats() async {
    final url = Uri.parse('https://api.thecatapi.com/v1/images/search?limit=10');
    final response = await http.get(
      url,
      headers: {
        'x-api-key': 'live_VuEOsv9mySEqKR5LmqpBXvVp4QfiPw8Y6pxTDPbaF7fT7r3mFtQNfnqFpfMstyYB',
      },
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      setState(() {
        catUrls = data.map((item) => item['url'] as String).toList();
      });
    } else {
      print('Error: ${response.statusCode}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cute Cats')),
      body: catUrls.isEmpty
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: catUrls.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.all(8),
            child: Image.network(catUrls[index]),
          );
        },
      ),
    );
  }
}
