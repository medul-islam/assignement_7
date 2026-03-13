import 'package:flutter/material.dart';
import 'CratWidgets/Card_Widgets.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Assignement-7",
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurpleAccent)),
      home: CardWidgets(),
    );
  }
}
