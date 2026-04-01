import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/sermons_screen.dart';
import 'screens/bible_screen.dart';
import 'screens/ministries_screen.dart';
import 'screens/contact_screen.dart';
import 'screens/visit_screen.dart';
import 'screens/events_screen.dart';

void main() {
  runApp(const CalvaryChapelApp());
}

class CalvaryChapelApp extends StatelessWidget {
  const CalvaryChapelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calvary Chapel Ndola',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF003366),
          primary: const Color(0xFF003366),
          secondary: const Color(0xFF0077CC),
        ),
        useMaterial3: true,
        fontFamily: 'sans-serif',
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF003366),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF003366),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
      home: const MainNavigation(),
      routes: {
        '/home': (ctx) => const HomeScreen(),
        '/sermons': (ctx) => const SermonsScreen(),
        '/bible': (ctx) => const BibleScreen(),
        '/ministries': (ctx) => const MinistriesScreen(),
        '/contact': (ctx) => const ContactScreen(),
        '/visit': (ctx) => const VisitScreen(),
        '/events': (ctx) => const EventsScreen(),
      },
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    SermonsScreen(),
    BibleScreen(),
    EventsScreen(),
    MinistriesScreen(),
  ];

  final List<BottomNavigationBarItem> _navItems = const [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
    BottomNavigationBarItem(icon: Icon(Icons.headphones), label: 'Sermons'),
    BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'Bible'),
    BottomNavigationBarItem(icon: Icon(Icons.event), label: 'Events'),
    BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Ministries'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: _navItems,
        selectedItemColor: const Color(0xFF003366),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
    );
  }
}
