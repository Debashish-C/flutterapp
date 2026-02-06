import 'package:flutter/material.dart';
import 'package:flutterapp/views/pages/login_page.dart';
import 'package:flutterapp/views/pages/onboarding.dart';
import 'package:lottie/lottie.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Lottie.asset('assets/lotties/waevy.json'),
                SizedBox(height: 20.0,),
                FittedBox(
                  child: Text('Debashish Sahu',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 500.0,
                    letterSpacing: 50.0
                  ),
                  ),
                ),
                SizedBox(
                  height: 40.0,
                ),
                FilledButton(
                  style: FilledButton.styleFrom(
                    minimumSize: Size(double.infinity, 40.0)
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return Onboarding();
                        },
                      ),
                    );
                  },
                  child: Text(
                    'Get Started',
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return LoginPage(title: 'Log In',);
                        },
                      ),
                    );
                  },
                  child: Text(
                    'Log In',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
