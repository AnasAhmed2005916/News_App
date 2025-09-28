import 'package:flutter/material.dart';

class Errormessage extends StatelessWidget {
  const Errormessage({super.key, required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(child: Text(message , style: TextStyle(fontWeight: FontWeight.bold , fontSize: 30),));
  }
}
