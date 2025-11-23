import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/Buttons/MainScreenCards.dart';
import 'package:get/get.dart';

class ProductSubScreen extends StatefulWidget {
  const ProductSubScreen({super.key});

  @override
  State<ProductSubScreen> createState() => _ProductSubScreenState();
}

class _ProductSubScreenState extends State<ProductSubScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          Image.asset(
            "lib/assets/images/background.jpg",
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            fit: BoxFit.fill,
          ),
          Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            color: Colors.black.withOpacity(0.5), // adjust opacity as needed
          ),
          Positioned(
            left: 0,
            child: GestureDetector(
              onTap: () {
                Get.back(result: "go");
              },
              child: const Padding(
                padding: EdgeInsets.all(18.0),
                child: Icon(Icons.arrow_back, color: Colors.white),
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: MainScreenCards(
                    cardName: "My Products",
                    isMainScreen: false,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: MainScreenCards(
                    cardName: "Add Product",
                    isMainScreen: false,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
