import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:tv_catalog/screens/tabs.dart';

final theme = ThemeData(
  useMaterial3: false,
  colorScheme: ColorScheme.fromSeed(
    // brightness: Brightness.light,
    seedColor: Colors.white,
  ),
  textTheme: GoogleFonts.latoTextTheme(),
);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: const FirebaseOptions(
    apiKey: 'AIzaSyCWx6V0oBshNE56puix0av0XtELS8qiqVc',
    appId: '1:697518063544:android:baae2b767110b3cd1f594d',
    messagingSenderId: '697518063544',
    projectId: 'tvcatalog-e59dd',
    storageBucket: 'tvcatalog-e59dd.appspot.com',
  ));
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: theme,
      home: const TabsScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
