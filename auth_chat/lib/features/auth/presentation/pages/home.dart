import 'dart:async';

import 'package:flutter/material.dart';

import 'signin.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState() {
    super.initState();
    // Navigate to Signin page after a delay
    Timer(
      const Duration(seconds: 3),
      () => Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => const Signin())),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Color(0x40000000),
              offset: Offset(0, 4),
              blurRadius: 4,
              spreadRadius: 0,
            ),
          ],
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xaa3F51F3), Color(0xFF3F51F3)],
          ),
        ),
        child: Stack(
          children: [
            // Background image
            Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/smiley.png'),
                  fit: BoxFit.cover,
                  opacity: 0.2,
                ),
              ),
            ),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 264,
                    height: 121,
                    decoration: BoxDecoration(
                      color: const Color(0xffffffff),
                      border: Border.all(color: Colors.white, width: 9.31),
                      borderRadius: const BorderRadius.all(
                        Radius.circular(31.03),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      'ECOM',
                      textAlign: TextAlign.start,
                      style: TextStyle(
                        fontFamily: 'CaveatBrush',
                        fontWeight: FontWeight.w400,
                        fontSize: 112,
                        letterSpacing: 2,
                        color: Color(0xff3F51F3),
                        height: 1,
                      ),
                    ),
                  ),
                  const Text(
                    'ECOMMERCE APP',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 36,
                      fontFamily: 'Poppins',
                      letterSpacing: 2,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
