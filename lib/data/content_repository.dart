import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/portfolio_content.dart';

const contentAssetPath = 'assets/content/portfolio.json';

PortfolioContent parsePortfolioContent(String json) =>
    PortfolioContent.fromJson(jsonDecode(json) as Map<String, dynamic>);

Future<PortfolioContent> loadPortfolioContent({AssetBundle? bundle}) async {
  final raw = await (bundle ?? rootBundle).loadString(contentAssetPath);
  return parsePortfolioContent(raw);
}
