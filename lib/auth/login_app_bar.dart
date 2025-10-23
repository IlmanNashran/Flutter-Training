import 'package:flutter/material.dart';
import 'package:flutter_training/auth/home.dart';
import 'package:flutter_training/auth/register_page.dart';
import 'package:flutter_training/main.dart';
import 'package:flutter_training/profile.dart';

class MyLoginAppBar extends StatefulWidget {
  final String? prefilledName;
  final String? prefilledEmail;

  const MyLoginAppBar({super.key, this.prefilledName, this.prefilledEmail});

  @override
  State<MyLoginAppBar> createState() => _MyLoginAppBarState();
}

class _MyLoginAppBarState extends State<MyLoginAppBar> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.prefilledEmail != null) {
      _email.text = widget.prefilledEmail!;
    }
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    final name = widget.prefilledName ?? 'User';
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => MyHome(username: name, email: _email.text)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        // title: const Text(
        //   'Login',
        //   style: TextStyle(
        //     color: Color.fromARGB(255, 168, 91, 3),
        //     fontWeight: FontWeight.bold,
        //   ),
        // ),
        backgroundColor: const Color(0xFFED6C02),
        centerTitle: true,
        elevation: 1,
        iconTheme: const IconThemeData(color: Color.fromARGB(255, 47, 10, 235)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _form,
          child: Column(
            children: [
              Image.asset(
                'lib/assets/FGV.jpg',
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
              ),

              const SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                  controller: _email,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) =>
                      value!.isEmpty ? 'Please enter your email' : null,
                ),
              ),

              const SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                  controller: _password,
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) =>
                      value!.isEmpty ? 'Please enter your password' : null,
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFED6C02),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    elevation: 2,
                  ),
                  onPressed: _submit,
                  child: const Text(
                    'Login',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),

              // Forgot Password Link
              SizedBox(
                child: TextButton(
                  onPressed: () {
                    // Navigator.pushReplacement(
                    //   context,
                    //   MaterialPageRoute(
                    //     builder: () => const RegisterPage2()),
                    // );
                  },
                  child: const Text(
                    'Forgot Password?',
                    style: TextStyle(
                      color: Color(0xFFFF8F00), // FGV Orange
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),

              //register link
              SizedBox(
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MyRegisterPage(),
                      ),
                    );
                  },
                  child: const Text(
                    'Don\'t have an account? Register',
                    style: TextStyle(
                      color: Color(0xFFFF8F00), // FGV Orange
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
