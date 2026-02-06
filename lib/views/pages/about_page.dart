
import 'package:flutter/material.dart';
import 'package:flutterapp/views/pages/expanded_flexible_test.dart';
import 'package:flutterapp/widgets/hero_widget.dart';
import 'dart:convert' as convert;

import 'package:http/http.dart' as http;

class AboutPage extends StatefulWidget {
  const AboutPage({super.key});

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {


  @override
  void initState() {
    getData();
    super.initState();
    
  }

 String ttitle = "";

  void getData() async {
    var url = Uri.https('bored-api.appbrewery.com','/random');

    var response = await http.get(url);

    if (response.statusCode == 200) {
        var jsonResponse = convert.jsonDecode(response.body) as Map<String, dynamic>;
        print(jsonResponse['activity']);

        setState(() {
           ttitle = jsonResponse['activity'];
        });
       
        
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('About'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              HeroWidget(title: 'Debashish Sahu'),
              SizedBox(height: 50.0,),
          
              SizedBox(height: 50.0,),
          
              Text(ttitle),
          
              FilledButton(onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return ExpandedFlexibleTest();
                }));
              }, child: Text('Go the Extended Page')),
            
            ],
          ),
        ),
      ),
    );
  }
}
