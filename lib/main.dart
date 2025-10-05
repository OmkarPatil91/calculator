import 'package:flutter/material.dart';
import 'Calculator_project.dart';

void main() {
  runApp(const MYapp());
}

class MYapp extends StatelessWidget{
  const MYapp({super.key});
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      home: Calculator_project(),
    );
  }
}
