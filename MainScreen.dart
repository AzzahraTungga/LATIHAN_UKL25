import 'package:flutter/material.dart';
import 'SplashScreen.dart';
import 'transaction.dart';
import 'Tampilan.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static final List<Widget> _widgetOptions = <Widget>[
    const MainScreen(),
    const TransactionScreen(),
    const Center(child: Text('Info Tukang/Chat')),
    const Center(child: Text('Tukang Saya/Deposit')),
    const Tampilan(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: Center(
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        shape: const CircularNotchedRectangle(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: const Icon(Icons.home),
              onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>  Tampilan()),
                      );
                    },
              color: _selectedIndex == 0 ? Colors.blue : Colors.grey,
            ),
            IconButton(
              icon: const Icon(Icons.history),
              onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>  TransactionScreen()),
                      );
                    },
              color: _selectedIndex == 1 ? Colors.blue : Colors.grey,
            ),
            IconButton(
              icon: const Icon(Icons.chat_bubble_outline),
              onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (cont
                      );
                    },
              color: _selectedIndex == 2 ? Colors.blue : Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}