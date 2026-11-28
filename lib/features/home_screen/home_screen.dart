import 'package:contacts_app/cores/assets_manager.dart';
import 'package:contacts_app/cores/colors_manager.dart';
import 'package:contacts_app/features/home_screen/widgets/contact_widget.dart';
import 'package:contacts_app/features/home_screen/widgets/floating_buttons_widget.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorsManager.darkBlue,
        title: Image.asset(AssetsManager.appBarLogo),
      ),
      body: ContactWidget(),
      floatingActionButton: FloatingButtonsWidget(),
    );
  }
}
