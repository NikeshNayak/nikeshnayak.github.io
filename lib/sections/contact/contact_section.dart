import 'package:flutter/material.dart';
import 'package:my_portfolio/components/default_button.dart';
import 'package:my_portfolio/components/section_title.dart';
import 'package:my_portfolio/constants.dart';
import 'package:my_portfolio/sections/responsive_layout.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveLayout(
      smallScreen: _ContactMobileView(),
      mediumScreen: _ContactTabletView(),
      largeScreen: _ContactDesktopView(),
    );
  }
}

class _ContactMobileView extends StatelessWidget {
  const _ContactMobileView();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFFE8F0F9),
        image: DecorationImage(
          fit: BoxFit.cover,
          image: AssetImage("assets/images/bg_img_2.png"),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
      child: Column(
        children: const [
          SizedBox(height: kDefaultPadding * 2),
          SectionTitle(
            title: "Contact Me",
            subTitle: "For Project inquiry and information",
            color: Color(0xFF07E24A),
          ),
          ContactBox()
        ],
      ),
    );
  }
}

class _ContactTabletView extends StatelessWidget {
  const _ContactTabletView();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFFE8F0F9),
        image: DecorationImage(
          fit: BoxFit.cover,
          image: AssetImage("assets/images/bg_img_2.png"),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
      child: Column(
        children: const [
          SizedBox(height: kDefaultPadding * 2.5),
          SectionTitle(
            title: "Contact Me",
            subTitle: "For Project inquiry and information",
            color: Color(0xFF07E24A),
          ),
          ContactBox()
        ],
      ),
    );
  }
}

class _ContactDesktopView extends StatelessWidget {
  const _ContactDesktopView();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFFE8F0F9),
        image: DecorationImage(
          fit: BoxFit.cover,
          image: AssetImage("assets/images/bg_img_2.png"),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding * 4),
      child: Column(
        children: const [
          SizedBox(height: kDefaultPadding * 2.5),
          SectionTitle(
            title: "Contact Me",
            subTitle: "For Project inquiry and information",
            color: Color(0xFF07E24A),
          ),
          ContactBox()
        ],
      ),
    );
  }
}

class ContactBox extends StatelessWidget {
  const ContactBox({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const ResponsiveLayout(
      smallScreen: _ContactBoxMobileView(),
      mediumScreen: _ContactBoxTabletView(),
      largeScreen: _ContactBoxDesktopView(),
    );
  }
}

class _ContactBoxMobileView extends StatelessWidget {
  const _ContactBoxMobileView();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
        top: kDefaultPadding * 2,
        bottom: kDefaultPadding * 3,
      ),
      padding: const EdgeInsets.all(kDefaultPadding),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: const [
          SizedBox(height: kDefaultPadding),
          ContactForm(),
        ],
      ),
    );
  }
}

class _ContactBoxTabletView extends StatelessWidget {
  const _ContactBoxTabletView();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
        top: kDefaultPadding * 2,
        bottom: kDefaultPadding * 3,
      ),
      padding: const EdgeInsets.all(kDefaultPadding * 2),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: const [
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     SocalCard(
          //       color: const Color(0xFFD9FFFC),
          //       iconSrc: "assets/images/skype.png",
          //       name: 'TheFlutterWay',
          //       press: () {},
          //     ),
          //     SocalCard(
          //       color: const Color(0xFFE4FFC7),
          //       iconSrc: "assets/images/whatsapp.png",
          //       name: 'TheFlutterWay',
          //       press: () {},
          //     ),
          //     SocalCard(
          //       color: const Color(0xFFE8F0F9),
          //       iconSrc: "assets/images/messanger.png",
          //       name: 'TheFlutterWay',
          //       press: () {},
          //     ),
          //   ],
          // ),
          SizedBox(height: kDefaultPadding),
          ContactForm(),
        ],
      ),
    );
  }
}

class _ContactBoxDesktopView extends StatelessWidget {
  const _ContactBoxDesktopView();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
        top: kDefaultPadding * 2,
        bottom: kDefaultPadding * 3,
      ),
      padding: const EdgeInsets.all(kDefaultPadding * 2),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: const [
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     SocalCard(
          //       color: const Color(0xFFD9FFFC),
          //       iconSrc: "assets/images/skype.png",
          //       name: 'TheFlutterWay',
          //       press: () {},
          //     ),
          //     SocalCard(
          //       color: const Color(0xFFE4FFC7),
          //       iconSrc: "assets/images/whatsapp.png",
          //       name: 'TheFlutterWay',
          //       press: () {},
          //     ),
          //     SocalCard(
          //       color: const Color(0xFFE8F0F9),
          //       iconSrc: "assets/images/messanger.png",
          //       name: 'TheFlutterWay',
          //       press: () {},
          //     ),
          //   ],
          // ),
          SizedBox(height: kDefaultPadding),
          ContactForm(),
        ],
      ),
    );
  }
}

class ContactForm extends StatelessWidget {
  const ContactForm({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Wrap(
        spacing: kDefaultPadding * 2.5,
        runSpacing: kDefaultPadding * 1.5,
        children: [
          TextFormField(
            onChanged: (value) {},
            decoration: const InputDecoration(
              labelText: "Your Name",
              hintText: "Enter Your Name",
            ),
          ),
          TextFormField(
            onChanged: (value) {},
            decoration: const InputDecoration(
              labelText: "Email Address",
              hintText: "Enter your email address",
            ),
          ),
          TextFormField(
            onChanged: (value) {},
            decoration: const InputDecoration(
              labelText: "Project Type",
              hintText: "Select Project Type",
            ),
          ),
          TextFormField(
            onChanged: (value) {},
            decoration: const InputDecoration(
              labelText: "Project Budget",
              hintText: "Select Project Budget",
            ),
          ),
          TextFormField(
            onChanged: (value) {},
            decoration: const InputDecoration(
              labelText: "Description",
              hintText: "Write some description",
            ),
          ),
          const SizedBox(height: kDefaultPadding),
          Center(
            child: FittedBox(
              child: DefaultButton(
                imageSrc: "assets/images/contact_icon.png",
                text: "Contact Me!",
                press: () {},
              ),
            ),
          )
        ],
      ),
    );
  }
}
