import 'package:flutter/material.dart';
import 'pages/market.dart';
import 'core/colors.dart';

class P2PApp extends StatelessWidget {
  const P2PApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'P2P Market',
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        fontFamily: 'Arial',
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.blue,
        ),
      ),
      home: const MarketPage(),
    );
  }
}