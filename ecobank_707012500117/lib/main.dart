import 'package:flutter/material.dart';
import 'loginpetugas_page.dart';

void main() {
  runApp(BandungEcoBank());
}

class BandungEcoBank extends StatelessWidget {
  const BandungEcoBank({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BandungEcoBank',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: LoginPetugasPage(),
    );
  }
}
