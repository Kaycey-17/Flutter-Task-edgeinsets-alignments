import 'package:flutter/material.dart';

class EdgeInsetsPage extends StatelessWidget {
  const EdgeInsetsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ramos EdgeInsets'),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const SizedBox(height: 20),

          Align(
            alignment: Alignment.center,
            child: Container(
              color: Colors.red,
              padding: const EdgeInsets.all(30),
              child: const Text(
                'EdgeInsets.all(30)',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
            ),
          ),

          const SizedBox(height: 20),

          Container(
            color: Colors.yellow,
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
            child: const Text(
              'EdgeInsets.symmetric(horizontal: 40, vertical: 10)',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
          ),

          const SizedBox(height: 20),

          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              color: Colors.blue,
              padding: const EdgeInsets.only(left: 10, top: 10, right: 5, bottom: 20),
              child: const Text(
                'EdgeInsets.only(left: 30, top: 10, right: 5, bottom: 20)',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
            ),
          ),

          const SizedBox(height: 20),

          Align(
            alignment: Alignment.center,
            child: Container(
              color: Colors.green,
              padding: const EdgeInsets.fromLTRB(10, 20, 30, 40),
              child: const Text(
                'EdgeInsets.fromLTRB(10, 20, 30, 40)',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
            ),
          ),

        ],
      ),
    );
  }
}