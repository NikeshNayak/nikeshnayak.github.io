import 'package:flutter/material.dart';

import 'data/content_repository.dart';
import 'home_page.dart';
import 'models/portfolio_content.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final content = await loadPortfolioContent();
  runApp(PortfolioApp(content: content));
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key, required this.content});

  final PortfolioContent content;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '${content.profile.name} — ${content.profile.title}',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: SelectionArea(child: HomePage(content: content)),
    );
  }
}
