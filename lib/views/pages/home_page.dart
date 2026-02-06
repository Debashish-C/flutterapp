import 'package:flutter/material.dart';
import 'package:flutterapp/views/pages/about_page.dart';
import 'package:flutterapp/widgets/container_widget.dart';
import 'package:flutterapp/widgets/hero_widget.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<String> lists = [
    'App Development',
    'Web Development',
    'AI & ML',
    'Scalable Backend'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Portfolio"),
        centerTitle: true,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const SizedBox(height: 20),

              /// 🔥 HERO SECTION
              HeroWidget(
                title: 'Debashish Sahu',
                nextPage: const AboutPage(),
              ),

              const SizedBox(height: 30),

              const Text(
                "Skills & Work",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              /// 🔥 SKILL CARDS
              ...List.generate(lists.length, (index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 15),
                  child: ContainerWidget(
                    title: lists[index],
                    description: 'Check out projects →',
                  ),
                );
              }),

              const SizedBox(height: 30),

              /// FOOTER
              Center(
                child: Text(
                  "Built with Flutter ❤️",
                  style: TextStyle(color: Colors.grey.shade600),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
