import 'package:animated_notch_bottom_bar/animated_notch_bottom_bar/animated_notch_bottom_bar.dart';
import 'package:flutter/material.dart';



class Page1 extends StatelessWidget {
  const Page1({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blueAccent,
      child: const Center(child: Text('Page 1')),
    );
  }
}

class Page2 extends StatelessWidget {
  const Page2({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.yellow,
      child: const Center(child: Text('Page 2')),
    );
  }
}

class Page3 extends StatelessWidget {
  const Page3({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.red,
      child: const Center(child: Text('Page 3')),
    );
  }
}

class Page4 extends StatelessWidget {
  const Page4({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blue,
      child: const Center(child: Text('Page 4')),
    );
  }
}

class Logiin extends StatefulWidget {
  const Logiin({super.key});

  @override
  State<Logiin> createState() => _NavPageState();
}

class _NavPageState extends State<Logiin> {
  final _pageController = PageController(initialPage: 0);
  final _notchBottomBarController = NotchBottomBarController(index: 0);

  @override
  void dispose() {
    _pageController.dispose();
    _notchBottomBarController.dispose();
    super.dispose();
  }

  final bottomBarPages = [
    const Page1(),
    const Page2(),
    const Page3(),
    const Page4(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Animated Notch Bottom Bar',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: PageView(
        controller: _pageController,
        onPageChanged: _notchBottomBarController.jumpTo,
        children: bottomBarPages.map((page) => page).toList(),
      ),
      extendBody: true,
      bottomNavigationBar: AnimatedNotchBottomBar(
        notchBottomBarController: _notchBottomBarController,
        onTap: _pageController.jumpToPage,
        bottomBarItems:
            NavItem.values.map((navItem) => navItem.option).toList(),
        kIconSize: 14.0,
        kBottomRadius: 18.0,
        color: Colors.white, //Color of the bottom bar
        notchColor: Colors.white,
        showShadow: false,
        durationInMilliSeconds: 200,
        showLabel: false,
      ),
    );
  }
}
enum NavItem {
  home,
  Profile,
  Agenda,
  Medicaments;

  IconData get iconData {
    switch (this) {
      case home:
        return Icons.home_filled;
      case Profile:
        return Icons.person;
      case Agenda:
        return Icons.favorite;
      case Medicaments:
        return Icons.settings;
    }
  }

  Color get color {
    switch (this) {
      case home:
        return Colors.green;
      case Profile:
        return Colors.blueAccent;
      case Agenda:
        return const Color.from(alpha: 1, red: 0.914, green: 0.118, blue: 0.388);
      case Medicaments:
        return Colors.yellow;
    }
  }

  String get title {
    switch (this) {
      case home:
        return 'Home';
      case Profile:
        return 'Profile';
      case Agenda:
        return 'Agenda';
      case Medicaments:
        return 'Settings';
    }
  }

  BottomBarItem get option {
    return BottomBarItem(
      inActiveItem: Icon(
        iconData,
        color: Colors.blueGrey,
      ),
      activeItem: Icon(
        iconData,
        color: color,
      ),
      itemLabel: title,
    );
  }
}