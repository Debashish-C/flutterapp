import 'package:flutter/material.dart';
import 'package:flutterapp/views/widget_tree.dart';
import 'package:lottie/lottie.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.title});

  final String title;
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController controllerEmail = TextEditingController();
  TextEditingController controllerPw = TextEditingController();

  String confirmEmail = '123';
  String confirmPass = 'avc';

  // @override
  // void initState() {
  //   print('Login page init state');
  //   super.initState();
  // }

  @override
  void dispose() {
    controllerEmail.dispose();
    controllerPw.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // double widthScreen = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return FractionallySizedBox(
                  widthFactor: constraints.maxWidth > 500 ? 0.5 : 0.8,
                  child: Column(
                    children: [
                      Lottie.asset('assets/lotties/waevy.json'),
                      SizedBox(height: 40.0),
                      TextField(
                        controller: controllerEmail,
                        decoration: InputDecoration(
                          hintText: 'Email',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20.0),
                          ),
                        ),
                        onEditingComplete: () {
                          setState(() {});
                        },
                      ),

                      SizedBox(height: 20.0),
                      TextField(
                        controller: controllerPw,
                        decoration: InputDecoration(
                          hintText: 'Password',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20.0),
                          ),
                        ),
                        onEditingComplete: () {
                          setState(() {});
                        },
                      ),

                      SizedBox(height: 40.0),
                      ElevatedButton(
                        onPressed: () {
                          onLogInPressed();
                        },
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(double.infinity, 40.0),
                        ),
                        child: Text(
                          widget.title,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18.0,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  void onLogInPressed() {
    if (confirmEmail == controllerEmail.text &&
        confirmPass == controllerPw.text) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) {
            return WidgetTree();
          },
        ),
        (route) => false,
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Wrong Id or PAssword')));
      //     SnackBar(
      //       duration: Duration(seconds: 5),
      //       content: Text('TEst Snake BAr'),
      //       behavior: SnackBarBehavior.floating,
      //       ));
      // },

      // child:Text('Snake Bar'));
    }
  }
}
