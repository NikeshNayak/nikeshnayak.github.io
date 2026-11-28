import 'package:flutter/material.dart';

class Service {
  final int id;
  final String title, image;
  final Color color;

  Service({
    required this.id,
    required this.title,
    required this.image,
    required this.color,
  });
}

// For demo list of service
List<Service> services = [
  Service(
    id: 1,
    title: "Flutter",
    image: "assets/images/flutter.png",
    color: const Color(0xFFD9FFFC),
  ),
  Service(
    id: 2,
    title: "Android",
    image: "assets/images/android.png",
    color: const Color(0xFFE4FFC7),
  ),
  Service(
    id: 3,
    title: "iOS",
    image: "assets/images/apple.png",
    color: const Color(0xFFFFF3DD),
  ),
  Service(
    id: 4,
    title: "Node Js",
    image: "assets/images/nodejs.png",
    color: const Color(0xFFFFE0E0),
  ),
  Service(
    id: 4,
    title: "MySQL",
    image: "assets/images/mysql.png",
    color: const Color(0xFFFFE0E0),
  ),
  Service(
    id: 4,
    title: "MongoDB",
    image: "assets/images/mongodb.png",
    color: const Color(0xFFFFE0E0),
  ),
  Service(
    id: 4,
    title: "Firebase",
    image: "assets/images/firebase.png",
    color: const Color(0xFFFFF5E0),
  ),
  Service(
    id: 4,
    title: "Github",
    image: "assets/images/github.png",
    color: const Color(0xFFFFE0E0),
  ),
];
