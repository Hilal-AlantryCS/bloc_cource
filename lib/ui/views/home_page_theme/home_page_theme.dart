import 'package:bloc_course/ui/views/home_page_theme/settengs_page_theme.dart';
import 'package:flutter/material.dart';

class HomePageTheme extends StatelessWidget {
  const HomePageTheme({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("Home Theme"),
          actions: [
            IconButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) {
                    return SettingsPageTheme();
                  },
                ));
              },
              icon: Icon(Icons.settings),
            )
          ],
        ),
        body: Center(
          child: Text(
            "Home",
            style: TextStyle(fontSize: 30),
          ),
        ),
      ),
    );
  }
}
