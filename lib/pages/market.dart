import 'package:flutter/material.dart';
import '../components/header.dart';
import '../components/tabs.dart';
import '../components/filters.dart';
import '../components/info_card.dart';
import '../components/offers.dart';
import '../components/navigation.dart';

class MarketPage extends StatelessWidget {
  const MarketPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Header(),
            Expanded(
              child: SingleChildScrollView(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1000),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 20,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MarketTabs(),
                          SizedBox(height: 20),
                          Filters(),
                          SizedBox(height: 20),
                          InfoCard(),
                          SizedBox(height: 20),
                          Offers(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNavigation(),
    );
  }
}