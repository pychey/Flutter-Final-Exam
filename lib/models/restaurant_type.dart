import 'package:flutter/material.dart';

enum RestaurantType {
  streetfood(name: 'STREETFOOD', color: Color.fromARGB(255, 243, 212, 33)),
  french(name: 'FRENCH', color: Colors.blue),
  italian(name: 'ITALIAN', color: Color.fromARGB(255, 50, 190, 22)),
  mexican(name: 'MEXICAN', color: Color.fromARGB(171, 187, 59, 27)),
  khmer(name: 'KHMER', color: Color.fromARGB(255, 58, 206, 193));

  final String name;
  final Color color;

  const RestaurantType({required this.name, required this.color});
}
