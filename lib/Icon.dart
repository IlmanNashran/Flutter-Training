import 'package:flutter/material.dart';

class MyIcon extends StatefulWidget {
  const MyIcon({super.key});

  @override
  State<MyIcon> createState() => _MyIconState();
}

class _MyIconState extends State<MyIcon> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 58, 87, 183)),
      ),
      home: Scaffold(
        body: Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  color: Colors.black12,
                  shape: BoxShape.circle,
                ),
              ),  
              Icon(
                Icons.star,
                size: 200,
                color: Colors.yellow,
              ),
              Icon(
                Icons.star,
                size: 150,
                color: Colors.orange,
              ),
              Icon(
                Icons.star,
                size: 100,
                color: Colors.red,
              ),
            ],
          ),
        ),
      ),
    );
  }
}