import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:my_portfolio/components/drawer_list_tile.dart';
import 'package:my_portfolio/constants.dart';
import 'package:my_portfolio/sections/about/about_section.dart';
import 'package:my_portfolio/sections/feedback/feedback_section.dart';
import 'package:my_portfolio/sections/recent_work/recent_work_section.dart';
import 'package:my_portfolio/sections/responsive_layout.dart';
import 'package:my_portfolio/sections/service/service_section.dart';
import 'package:my_portfolio/sections/topSection/top_section.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isInit = true;

  final _topSectionKey = GlobalKey();

  final _aboutSectionKey = GlobalKey();

  final _servicesSectionKey = GlobalKey();

  final _workSectionKey = GlobalKey();

  final _feedbackSectionKey = GlobalKey();

  final _contactSectionKey = GlobalKey();

  Future<String> getVisitorInfo() async {
    String url = "https://ipinfo.io/json?token=1e6a466ec6cd7d";
    try {
      final response = await http.get(Uri.parse(url));
      if (kDebugMode) {
        print(response.body);
      }
      return response.body;
    } catch (error) {
      if (kDebugMode) {
        print(error);
      }
      rethrow;
    }
  }

  Future<void> visitApi(Map<String, String> data) async {
    String url = "https://www.nikeshnayak.com/visit.php";
    try {
      final response = await http.post(Uri.parse(url), body: data);
      print(response.body);
    } catch (error) {
      if (kDebugMode) {
        print(error);
      }
      rethrow;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_isInit) {
      getVisitorInfo().then((responseStr) async {
        final responseJson = jsonDecode(responseStr) as Map<String, dynamic>;
        await visitApi({
          'ip' : responseJson['ip'] as String,
          'city' : responseJson['city'] as String,
          'region' : responseJson['region'] as String,
          'country' : responseJson['country'] as String,
          'loc' : responseJson['loc'] as String,
          'org' : responseJson['org'] as String,
          'postal' : responseJson['postal'] as String,
          'timezone' : responseJson['timezone'] as String,
        });
      });
      _isInit = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: ResponsiveLayout.isSmallScreen(context) || ResponsiveLayout.isMediumScreen(context)
          ? Drawer(
              width: 200,
              elevation: 8.0,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(8),
                  bottomRight: Radius.circular(8),
                ),
              ),
              backgroundColor: const Color.fromRGBO(6, 23, 50, 1.0),
              child: Column(
                children: [
                  const SizedBox(height: 15),
                  InkWell(
                    onTap: () {
                      Scrollable.ensureVisible(
                        _topSectionKey.currentContext!,
                        duration: const Duration(seconds: 1),
                        curve: Curves.easeOut,
                      );
                    },
                    borderRadius: BorderRadius.circular(40),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white,
                          width: 2.0,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            blurRadius: 5.0,
                            color: Colors.white,
                          )
                        ],
                      ),
                      padding: const EdgeInsets.all(2.0),
                      child: CircleAvatar(
                        radius: 40,
                        backgroundColor: Colors.white,
                        // backgroundColor: Color(0xFFFFE0E0),
                        // backgroundImage: const AssetImage("assets/images/bg5.jpg"),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(40),
                          child: Image.asset(
                            "assets/images/profile_pic.png",
                            height: 80,
                            width: double.maxFinite,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Hello There!",
                    style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                          color: Colors.white,
                          fontSize: 13,
                          height: 1.5,
                        ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Nikesh Nayak",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Expert Mobile App Developer",
                    style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                          color: Colors.white,
                          fontSize: 10,
                          height: 1.5,
                        ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  const Divider(
                    color: Colors.white,
                    thickness: 0.3,
                    height: 1.0,
                  ),
                  const SizedBox(height: 8),
                  DrawerListTile(
                    iconData: Icons.home,
                    title: "Home",
                    itemHandler: () {
                      Scrollable.ensureVisible(
                        _topSectionKey.currentContext!,
                        duration: const Duration(seconds: 1),
                        curve: Curves.easeOut,
                      );
                    },
                  ),
                  const Divider(
                    height: 1.0,
                    thickness: 0.5,
                    color: Color.fromRGBO(6, 23, 50, 0.2),
                  ),
                  DrawerListTile(
                    iconData: Icons.home,
                    title: "About",
                    itemHandler: () {
                      Scrollable.ensureVisible(
                        _aboutSectionKey.currentContext!,
                        duration: const Duration(seconds: 1),
                        curve: Curves.easeOut,
                      );
                    },
                  ),
                  const Divider(
                    height: 1.0,
                    thickness: 0.5,
                    color: Color.fromRGBO(6, 23, 50, 0.2),
                  ),
                  DrawerListTile(
                    iconData: Icons.home,
                    title: "Services",
                    itemHandler: () {
                      Scrollable.ensureVisible(
                        _servicesSectionKey.currentContext!,
                        duration: const Duration(seconds: 1),
                        curve: Curves.easeOut,
                      );
                    },
                  ),
                  const Divider(
                    height: 1.0,
                    thickness: 0.5,
                    color: Color.fromRGBO(6, 23, 50, 0.2),
                  ),
                  DrawerListTile(
                    iconData: Icons.home,
                    title: "Portfolio",
                    itemHandler: () {
                      Scrollable.ensureVisible(
                        _workSectionKey.currentContext!,
                        duration: const Duration(seconds: 1),
                        curve: Curves.easeOut,
                      );
                    },
                  ),
                  const Divider(
                    height: 1.0,
                    thickness: 0.5,
                    color: Color.fromRGBO(6, 23, 50, 0.2),
                  ),
                  DrawerListTile(
                    iconData: Icons.home,
                    title: "Testimonials",
                    itemHandler: () {
                      Scrollable.ensureVisible(
                        _feedbackSectionKey.currentContext!,
                        duration: const Duration(seconds: 1),
                        curve: Curves.easeOut,
                      );
                    },
                  ),
                  // const Divider(
                  //   height: 1.0,
                  //   thickness: 0.5,
                  //   color: Color.fromRGBO(6, 23, 50, 0.2),
                  // ),
                  // DrawerListTile(
                  //   iconData: Icons.home,
                  //   title: "Contact",
                  //   itemHandler: () {
                  //     Scrollable.ensureVisible(
                  //       _feedbackSectionKey.currentContext!,
                  //       duration: const Duration(seconds: 1),
                  //       curve: Curves.easeOut,
                  //     );
                  //   },
                  // )
                ],
              ),
            )
          : null,
      body: ResponsiveLayout(
        smallScreen: _HomeMobileView(
          topSectionKey: _topSectionKey,
          aboutSectionKey: _aboutSectionKey,
          servicesSectionKey: _servicesSectionKey,
          workSectionKey: _workSectionKey,
          feedbackSectionKey: _feedbackSectionKey,
          contactSectionKey: _contactSectionKey,
        ),
        mediumScreen: _HomeTabletView(
          topSectionKey: _topSectionKey,
          aboutSectionKey: _aboutSectionKey,
          servicesSectionKey: _servicesSectionKey,
          workSectionKey: _workSectionKey,
          feedbackSectionKey: _feedbackSectionKey,
          contactSectionKey: _contactSectionKey,
        ),
        largeScreen: _HomeDesktopView(
          topSectionKey: _topSectionKey,
          aboutSectionKey: _aboutSectionKey,
          servicesSectionKey: _servicesSectionKey,
          workSectionKey: _workSectionKey,
          feedbackSectionKey: _feedbackSectionKey,
          contactSectionKey: _contactSectionKey,
        ),
      ),
    );
  }
}

class _HomeMobileView extends StatelessWidget {
  final GlobalKey<State<StatefulWidget>> topSectionKey;
  final GlobalKey<State<StatefulWidget>> aboutSectionKey;
  final GlobalKey<State<StatefulWidget>> servicesSectionKey;
  final GlobalKey<State<StatefulWidget>> workSectionKey;
  final GlobalKey<State<StatefulWidget>> feedbackSectionKey;
  final GlobalKey<State<StatefulWidget>> contactSectionKey;

  const _HomeMobileView({
    required this.topSectionKey,
    required this.aboutSectionKey,
    required this.servicesSectionKey,
    required this.workSectionKey,
    required this.feedbackSectionKey,
    required this.contactSectionKey,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SingleChildScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          child: Column(
            children: [
              Container(
                key: topSectionKey,
                child: TopSection(
                  topSectionKey: topSectionKey,
                  aboutSectionKey: aboutSectionKey,
                  servicesSectionKey: servicesSectionKey,
                  workSectionKey: workSectionKey,
                  feedbackSectionKey: feedbackSectionKey,
                  contactSectionKey: contactSectionKey,
                ),
              ),
              const SizedBox(height: kDefaultPadding),
              Container(
                key: aboutSectionKey,
                child: const AboutSection(),
              ),
              Container(
                key: servicesSectionKey,
                child: const ServiceSection(),
              ),
              Container(
                key: workSectionKey,
                child: const WorkSection(),
              ),
              Container(
                key: feedbackSectionKey,
                child: const FeedbackSection(),
              ),
              const SizedBox(height: kDefaultPadding),
              // Container(
              //   key: contactSectionKey,
              //   child: const ContactSection(),
              // ),
              // This SizeBox just for demo
              // SizedBox(
              //   height: 500,
              // )
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Developed By ',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 12,
                    ),
                  ),
                  InkWell(
                    onTap: () async {
                      String profileUrl = "https://www.upwork.com/freelancers/~018d40d619cf1e7fe5";
                      await canLaunchUrl(Uri.parse(profileUrl)) ? await launchUrl(Uri.parse(profileUrl)) : throw 'Could not launch $profileUrl';
                    },
                    child: const Text(
                      'Nikesh Nayak',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: kDefaultPadding),
            ],
          ),
        ),
        Align(
          alignment: Alignment.topLeft,
          child: Padding(
            padding: const EdgeInsets.only(
              top: 16.0,
              left: 16.0,
            ),
            child: InkWell(
              onTap: () {
                if (Scaffold.of(context).isDrawerOpen) {
                  Scaffold.of(context).closeDrawer();
                } else {
                  Scaffold.of(context).openDrawer();
                }
              },
              child: const PhysicalModel(
                color: Colors.white,
                shape: BoxShape.circle,
                elevation: 8,
                shadowColor: Colors.grey,
                child: Padding(
                  padding: EdgeInsets.all(10.0),
                  child: Icon(
                    Icons.menu,
                    size: 28,
                    color: Color.fromRGBO(6, 23, 49, 1.0),
                  ),
                ),
              ),
            ),
          ),
        )
      ],
    );
  }
}

class _HomeTabletView extends StatelessWidget {
  final GlobalKey<State<StatefulWidget>> topSectionKey;
  final GlobalKey<State<StatefulWidget>> aboutSectionKey;
  final GlobalKey<State<StatefulWidget>> servicesSectionKey;
  final GlobalKey<State<StatefulWidget>> workSectionKey;
  final GlobalKey<State<StatefulWidget>> feedbackSectionKey;
  final GlobalKey<State<StatefulWidget>> contactSectionKey;

  const _HomeTabletView({
    required this.topSectionKey,
    required this.aboutSectionKey,
    required this.servicesSectionKey,
    required this.workSectionKey,
    required this.feedbackSectionKey,
    required this.contactSectionKey,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SingleChildScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          child: Column(
            children: [
              Container(
                key: topSectionKey,
                child: TopSection(
                  topSectionKey: topSectionKey,
                  aboutSectionKey: aboutSectionKey,
                  servicesSectionKey: servicesSectionKey,
                  workSectionKey: workSectionKey,
                  feedbackSectionKey: feedbackSectionKey,
                  contactSectionKey: contactSectionKey,
                ),
              ),
              const SizedBox(height: kDefaultPadding * 2),
              Container(
                key: aboutSectionKey,
                child: const AboutSection(),
              ),
              Container(
                key: servicesSectionKey,
                child: const ServiceSection(),
              ),
              Container(
                key: workSectionKey,
                child: const WorkSection(),
              ),
              Container(
                key: feedbackSectionKey,
                child: const FeedbackSection(),
              ),
              const SizedBox(height: kDefaultPadding),
              // Container(
              //   key: contactSectionKey,
              //   child: const ContactSection(),
              // ),
              // This SizeBox just for demo
              // SizedBox(
              //   height: 500,
              // )
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Developed By ',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 12,
                    ),
                  ),
                  InkWell(
                    onTap: () async {
                      String profileUrl = "https://www.upwork.com/freelancers/~018d40d619cf1e7fe5";
                      await canLaunchUrl(Uri.parse(profileUrl)) ? await launchUrl(Uri.parse(profileUrl)) : throw 'Could not launch $profileUrl';
                    },
                    child: const Text(
                      'Nikesh Nayak',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: kDefaultPadding),
            ],
          ),
        ),
        Align(
          alignment: Alignment.topLeft,
          child: Padding(
            padding: const EdgeInsets.only(
              top: 16.0,
              left: 16.0,
            ),
            child: InkWell(
              onTap: () {
                if (Scaffold.of(context).isDrawerOpen) {
                  Scaffold.of(context).closeDrawer();
                } else {
                  Scaffold.of(context).openDrawer();
                }
              },
              child: const PhysicalModel(
                color: Colors.white,
                shape: BoxShape.circle,
                elevation: 5,
                shadowColor: Colors.white,
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Icon(
                    Icons.menu,
                    size: 28,
                    color: Color.fromRGBO(6, 23, 49, 1.0),
                  ),
                ),
              ),
            ),
          ),
        )
      ],
    );
  }
}

class _HomeDesktopView extends StatelessWidget {
  final GlobalKey<State<StatefulWidget>> topSectionKey;
  final GlobalKey<State<StatefulWidget>> aboutSectionKey;
  final GlobalKey<State<StatefulWidget>> servicesSectionKey;
  final GlobalKey<State<StatefulWidget>> workSectionKey;
  final GlobalKey<State<StatefulWidget>> feedbackSectionKey;
  final GlobalKey<State<StatefulWidget>> contactSectionKey;

  const _HomeDesktopView({
    required this.topSectionKey,
    required this.aboutSectionKey,
    required this.servicesSectionKey,
    required this.workSectionKey,
    required this.feedbackSectionKey,
    required this.contactSectionKey,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      child: Column(
        children: [
          Container(
            key: topSectionKey,
            child: TopSection(
              topSectionKey: topSectionKey,
              aboutSectionKey: aboutSectionKey,
              servicesSectionKey: servicesSectionKey,
              workSectionKey: workSectionKey,
              feedbackSectionKey: feedbackSectionKey,
              contactSectionKey: contactSectionKey,
            ),
          ),
          const SizedBox(height: kDefaultPadding * 2),
          Container(
            key: aboutSectionKey,
            child: const AboutSection(),
          ),
          Container(
            key: servicesSectionKey,
            child: const ServiceSection(),
          ),
          Container(
            key: workSectionKey,
            child: const WorkSection(),
          ),
          Container(
            key: feedbackSectionKey,
            child: const FeedbackSection(),
          ),
          // Container(
          //   key: contactSectionKey,
          //   child: const ContactSection(),
          // ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Developed By ',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 12,
                ),
              ),
              InkWell(
                onTap: () async {
                  String profileUrl = "https://www.upwork.com/freelancers/~018d40d619cf1e7fe5";
                  await canLaunchUrl(Uri.parse(profileUrl)) ? await launchUrl(Uri.parse(profileUrl)) : throw 'Could not launch $profileUrl';
                },
                child: const Text(
                  'Nikesh Nayak',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: kDefaultPadding),
        ],
      ),
    );
  }
}
