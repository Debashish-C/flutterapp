import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MaterialApp(home: BlogPage()));
}

class BlogPage extends StatefulWidget {
  const BlogPage({super.key});

  @override
  State<BlogPage> createState() => _BlogPageState();
}

class Blog {
  final String title;
  final String body;

  Blog({required this.title, required this.body});
}

/// 🔥 Fetch random blog
Future<Blog> getData() async {
  final response = await http.get(
    Uri.parse("https://dummyjson.com/posts"),
  );

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    List posts = data["posts"];

    final randomPost = posts[Random().nextInt(posts.length)];

    return Blog(
      title: randomPost["title"],
      body: randomPost["body"],
    );
  } else {
    throw Exception("Failed with status ${response.statusCode}");
  }
}

class _BlogPageState extends State<BlogPage> {
  late Future<Blog> blogFuture;

  @override
  void initState() {
    super.initState();
    blogFuture = getData();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
        child: FutureBuilder<Blog>(
          future: blogFuture,
          builder: (context, snapshot) {

            /// LOADING
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            }

            /// ERROR
            if (snapshot.hasError) {
              return Text("Error: ${snapshot.error}");
            }

            /// DATA
            if (snapshot.hasData) {
              final blog = snapshot.data!;

              return Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      blog.title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      blog.body,
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 30),

                    /// reload button
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          blogFuture = getData();
                        });
                      },
                      child: const Text("Load Another Blog"),
                    )
                  ],
                ),
              );
            }

            return const Text("No data");
          },
        ),
      );
  }
}
