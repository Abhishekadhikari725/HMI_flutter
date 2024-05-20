import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

AppBar buildAppBar(BuildContext context, String title) {
  return AppBar(
    title: Text(
      title,
      style: TextStyle(
          color: Colors.red, fontSize: 18, fontWeight: FontWeight.bold),
    ),
    centerTitle: true,
    backgroundColor: Color.fromARGB(255, 14, 55, 89),
    elevation: 2.0,
    leading: IconButton(
      icon: SvgPicture.asset(
        'assets/icons/back-arrow.svg',
        height: 20,
        width: 20,
      ),
      onPressed: () {
        Navigator.pop(context);
      },
    ),
    actions: [
      IconButton(
        icon: SvgPicture.asset(
          'assets/icons/home-icon-silhouette.svg',
          height: 20,
          width: 20,
        ),
        onPressed: () {
          Navigator.popUntil(context, (route) => route.isFirst);
        },
      ),
    ],
  );
}

AppBar buildHomePageAppBar(BuildContext context) {
  return AppBar(
    backgroundColor: Color.fromARGB(240, 99, 52, 157),
    toolbarHeight: 70.0,
    centerTitle: true,
    title: Image.asset(
      'assets/images/Logo.png',
      height: 140, // Adjust the height as needed
    ),
    automaticallyImplyLeading: false, // Remove the back button
    flexibleSpace: PreferredSize(
      preferredSize: Size.fromHeight(300.0), // Set the height of the AppBar
      child: Container(
        alignment: Alignment.center,
        child: Image.asset(
          'assets/images/Logo.png',
          height: 200, // Adjust the height of the logo
        ),
      ),
    ),
  );
}
