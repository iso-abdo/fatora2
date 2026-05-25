import 'package:flutter/material.dart';

import '../customers/pages/customers_page.dart';

import '../inventory/inventory_page.dart';

import '../analytics/analytics_page.dart';

class HomePage extends StatefulWidget {

  const HomePage({super.key});

  @override
  State<HomePage> createState() =>
      _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int currentIndex = 0;

  final pages = [

    const CustomersPage(),

    const InventoryPage(),

    const AnalyticsPage(),
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: pages[currentIndex],

      bottomNavigationBar:
      NavigationBar(

        selectedIndex: currentIndex,

        onDestinationSelected: (index) {

          setState(() {

            currentIndex = index;
          });
        },

        destinations: const [

          NavigationDestination(

            icon: Icon(Icons.people),

            label: "العملاء",
          ),

          NavigationDestination(

            icon: Icon(Icons.inventory_2),

            label: "العهدة",
          ),

          NavigationDestination(

            icon: Icon(Icons.analytics),

            label: "التحليلات",
          ),
        ],
      ),
    );
  }
}