import 'package:flutter/material.dart';
import 'package:flutterapp/data/constants.dart';
import 'package:flutterapp/data/notifiers.dart';
import 'package:flutterapp/views/pages/blog_page.dart';
import 'package:flutterapp/views/pages/home_page.dart';
import 'package:flutterapp/views/pages/profile_page.dart';
import 'package:flutterapp/views/pages/settings_page.dart';
import 'package:flutterapp/widgets/navbar_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

List<Widget> pages = [HomePage(), ProfilePage(), BlogPage()];

class WidgetTree extends StatelessWidget {
  const WidgetTree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Debashish Sahu'),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () async {
            isDarkModeNotifier.value = !isDarkModeNotifier.value;
            final SharedPreferences pref = await SharedPreferences.getInstance();
            await pref.setBool(KConstants.isDarkKey, isDarkModeNotifier.value);
          }, icon: ValueListenableBuilder(valueListenable: isDarkModeNotifier, builder: (context, value, child) {
            return value == true ? Icon(Icons.dark_mode) :  Icon(Icons.light_mode); 
          },),),
          IconButton(onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder:(context) { return SettingsPage(title: "Settings Flutter",);},),);

          }, icon: Icon(Icons.settings),
          ),
        ],
      ),
      body: ValueListenableBuilder(valueListenable: selectedPageNotifier, builder:(context, value, child) {
        return pages.elementAt(value);
      },),
      bottomNavigationBar: NavbarWidget(),
    );
  }
}
