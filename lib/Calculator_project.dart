import 'package:flutter/material.dart';

class Calculator_project extends StatefulWidget {
  const Calculator_project({super.key});
  @override
  State<Calculator_project> createState() => _Calculator_project();
}

class _Calculator_project extends State<Calculator_project> {
  final TextEditingController te1 = TextEditingController();
  final TextEditingController te2 = TextEditingController();
  double result = 0;
  final border = const OutlineInputBorder(
    borderSide: BorderSide(
      color: Colors.white,
      width: 5.0,
      style: BorderStyle.solid,
    ),
    borderRadius: BorderRadius.all(Radius.circular(60)),
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Calculator"),
        backgroundColor: Colors.orange,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              result.toString(),
              style: const TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: TextField(
                controller: te1,
                style: const TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  hintText: "Enter the first number",
                  hintStyle: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    
                  ),
                ),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: te2,
                style: const TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  hintText: "Enter the first number",
                  hintStyle: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
              ),
            ),
            Row( 
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              
              child: Align(
                alignment: Alignment.centerLeft,
              child: TextButton(
                
                onPressed: () {
                  setState(() {
                    result = double.parse(te1.text) + double.parse(te2.text);
                  });
                },
                style: TextButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(200, 50)
                  
                ),
                child: const Text("+"),
              ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              
              child: Align(
                alignment: Alignment.centerLeft,
              child: TextButton(
                
                onPressed: () {
                  setState(() {
                    result = double.parse(te1.text) - double.parse(te2.text);
                  });
                },
                style: TextButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(200, 50)
                  
                ),
                child: const Text("-"),
              ),
              ),
            ),
              ],
            ),
            Row( 
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              
              child: Align(
                alignment: Alignment.centerLeft,
              child: TextButton(
                
                onPressed: () {
                  setState(() {
                    result = double.parse(te1.text) * double.parse(te2.text);
                  });
                },
                style: TextButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(200, 50)
                  
                ),
                child: const Text("*"),
              ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              
              child: Align(
                alignment: Alignment.centerLeft,
              child: TextButton(
                
                onPressed: () {
                  setState(() {
                    result = double.parse(te1.text) / double.parse(te2.text);
                  });
                },
                style: TextButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(200, 50)
                  
                ),
                child: const Text("/"),
              ),
              ),
            ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
