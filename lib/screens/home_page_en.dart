// home_page_en.dart
import 'package:dp/screens/home_screen.dart';
import 'package:flutter/material.dart';
 

class HomePageEN extends StatelessWidget {
  const HomePageEN({super.key});

  @override
  Widget build(BuildContext context) {
    return const HomePageContent(languageCode: 'en');
  }
}