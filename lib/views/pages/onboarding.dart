import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key,
  });


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: Column(
              children: [
                Lottie.asset('assets/lotties/waevy.json', height: 200.0),
                SizedBox(height: 40.0),
             Text('Landing to the Portfolio of Debashish Sahu', style: TextStyle(fontWeight: FontWeight.w300),textAlign: TextAlign.justify,),
                FilledButton(onPressed: (){}, child: Text('Next')) 
              ],
            ),
          )
        )
      )
    );
    }

}