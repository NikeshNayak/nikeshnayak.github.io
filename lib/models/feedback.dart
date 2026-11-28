import 'package:flutter/material.dart';

class Feedback {
  final String name, review, userPic;
  final int id;
  final Color color;

  Feedback({
    required this.name,
    required this.review,
    required this.userPic,
    required this.id,
    required this.color,
  });
}

// List of demo feedbacks
List<Feedback> feedbacks = [
  Feedback(
    id: 1,
    name: "Pontus Calais\n(Fight On Time)",
    review: '''"Nikesh have been top class to work with. He took care of every obstacle immediately and was always on the line if we needed him.

He is a hard working developer and understood our vision for the application fast.

We will work with him in the future and would definitely recommend him to others."''',
    userPic: "assets/images/pontus_calais.jpeg",
    color: const Color(0xFFFFF3DD),
  ),
  Feedback(
    id: 2,
    name: "Harish Rajput\n(Mataji Fashion)",
    review: '''"Good Job Nikesh. We are very satisfies with your work & your efforts to our project. You are very professional at your work. We will definitely work you more in future."''',
    userPic: "assets/images/profile_avatar.png",
    color: const Color(0xFFFFE0E0),
  ),
  Feedback(
    id: 3,
    name: "Biren Patel\n(Food Hunt)",
    review: '''"He is very good developer and my apps are successfully running on the market right now. He is very fast in the software development. 
    
It took just 4-5 months for him to develop whole food delivery system. 

Quick understandability of client's goal that what client wants. I will definitely work with him more in future & recommend him to others."''',
    userPic: "assets/images/profile_avatar.png",
    color: const Color(0xFFD9FFFC),
  ),
];

String review = '''"Nikesh have been top class to work with. He took care of every obstacle immediately and was always on the line if we needed him.

He is a hard working developer and understood our vision for the application fast.

We will work with him in the future and would definitely recommend him to others."''';
