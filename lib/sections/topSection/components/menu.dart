import 'package:flutter/material.dart';

import '../../../constants.dart';

class Menu extends StatefulWidget {
  final GlobalKey topSectionKey;
  final GlobalKey aboutSectionKey;
  final GlobalKey servicesSectionKey;
  final GlobalKey workSectionKey;
  final GlobalKey feedbackSectionKey;
  final GlobalKey contactSectionKey;

  const Menu({super.key,
    required this.topSectionKey,
    required this.aboutSectionKey,
    required this.servicesSectionKey,
    required this.workSectionKey,
    required this.feedbackSectionKey,
    required this.contactSectionKey,
  });

  @override
  MenuState createState() => MenuState();
}

class MenuState extends State<Menu> {
  int selectedIndex = 0;
  int hoverIndex = 0;
  List<String> menuItems = ["Home", "About", "Services", "Portfolio", "Testimonials"];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      margin: const EdgeInsets.symmetric(horizontal: kDefaultPadding * 3),
      width: MediaQuery.of(context).size.width - (kDefaultPadding * 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
        boxShadow: [kDefaultShadow],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(
          menuItems.length,
          (index) => buildMenuItem(index),
        ),
      ),
    );
  }

  Widget buildMenuItem(int index) => InkWell(
        onTap: () {
          setState(() {
            selectedIndex = index;
          });
          switch (index) {
            case 0:
              Scrollable.ensureVisible(
                widget.topSectionKey.currentContext!,
                duration: const Duration(seconds: 1),
                curve: Curves.easeOut,
              );
              break;
            case 1:
              Scrollable.ensureVisible(
                widget.aboutSectionKey.currentContext!,
                duration: const Duration(seconds: 1),
                curve: Curves.easeOut,
              );
              break;
            case 2:
              Scrollable.ensureVisible(
                widget.servicesSectionKey.currentContext!,
                duration: const Duration(seconds: 1),
                curve: Curves.easeOut,
              );
              break;
            case 3:
              Scrollable.ensureVisible(
                widget.workSectionKey.currentContext!,
                duration: const Duration(seconds: 1),
                curve: Curves.easeOut,
              );
              break;
            case 4:
              Scrollable.ensureVisible(
                widget.feedbackSectionKey.currentContext!,
                duration: const Duration(seconds: 1),
                curve: Curves.easeOut,
              );
              break;
            case 5:
              Scrollable.ensureVisible(
                widget.contactSectionKey.currentContext!,
                duration: const Duration(seconds: 1),
                curve: Curves.easeOut,
              );
              break;
          }
        },
        onHover: (value) {
          setState(() {
            value ? hoverIndex = index : hoverIndex = selectedIndex;
          });
        },
        child: Container(
          height: 100,
          alignment: Alignment.center,
          child: Stack(
            children: [
              SizedBox(
                height: 100,
                width: 130,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      menuItems[index],
                      style: const TextStyle(
                        fontSize: 20,
                        color: kTextColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              // Hover
              AnimatedPositioned(
                duration: const Duration(milliseconds: 200),
                right: 0,
                left: 0,
                bottom: selectedIndex != index && hoverIndex == index ? -24 : -38,
                child: SizedBox(
                  width: 100,
                  child: Image.asset(
                    "assets/images/Hover.png",
                    fit: BoxFit.fitWidth,
                  ),
                ),
              ),
              // Select
              AnimatedPositioned(
                duration: const Duration(milliseconds: 200),
                right: 0,
                left: 0,
                bottom: selectedIndex == index ? -8 : -38,
                child: SizedBox(
                  width: 100,
                  child: Image.asset(
                    "assets/images/Hover.png",
                    fit: BoxFit.fitWidth,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
}
