import 'package:flutter/material.dart';

class MyLoadingScreenState extends StatefulWidget {
  const MyLoadingScreenState({super.key});

  @override
  State<MyLoadingScreenState> createState() => _MyLoadingScreenState();
}

class _MyLoadingScreenState extends State<MyLoadingScreenState> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        // Navigator.of(context).pushReplacement(
        //   context,
        //   MaterialPageRoute(builder: (context) => const LoginScreen()),
        // );
      }
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}


