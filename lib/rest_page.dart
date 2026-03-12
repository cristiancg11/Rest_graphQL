import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class RestPage extends StatefulWidget {
  const RestPage({super.key});

  @override
  State<RestPage> createState() => _RestPageState();
}

class _RestPageState extends State<RestPage> {

  List posts = [];

  Future<void> fetchPosts() async {

    final response = await http.get(
      Uri.parse("https://jsonplaceholder.typicode.com/posts"),
    );

    if (response.statusCode == 200) {

      final data = json.decode(response.body);

      setState(() {
        posts = data;
      });

    }
  }

  @override
  void initState() {
    super.initState();
    fetchPosts();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("REST API Data"),
      ),
      body: ListView.builder(
        itemCount: posts.length,
        itemBuilder: (context, index) {

          final post = posts[index];

          return ListTile(
            title: Text(post["title"]),
            subtitle: Text(post["body"]),
          );
        },
      ),
    );
  }
}