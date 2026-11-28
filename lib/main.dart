import 'package:contacts_app/cores/colors_manager.dart';
import 'package:contacts_app/features/home_screen/home_screen.dart';
import 'package:contacts_app/prefs_manager/prefs_manager.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrefsManager.loadContacts();
  runApp(ContactsApp());
}

class ContactsApp extends StatelessWidget {
  const ContactsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: ColorsManager.darkBlue),
      home: HomeScreen(),
    );
  }
}
