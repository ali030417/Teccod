import 'package:flutter/material.dart';
import 'package:teccod/screens/create_order_screen.dart';
void main (){
  runApp (MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "TECCOD",
      home: CreateOrderScreen (),
    );
  }
}