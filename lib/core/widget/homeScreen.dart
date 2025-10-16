import 'package:ecommerce_app/core/constants/Appcolor.dart';
import 'package:ecommerce_app/feature/view/tabs/amazonlikepage/ui/amazon_tab.dart';
import 'package:ecommerce_app/feature/view/tabs/category/categorytab.dart';
import 'package:ecommerce_app/feature/view/tabs/favourittab/favourittab.dart';
import 'package:ecommerce_app/feature/view/tabs/profile/profiltab.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _slctdindx = 0;
  @override
  Widget build(BuildContext context) {
    List<Widget> tabs = [
      Categorytab(),
      Amazontab(),
      favourittab(),
      Profiltab(),
    ];
    return Scaffold(
      body: tabs[_slctdindx],
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          _slctdindx = value;
          setState(() {});
        },
        currentIndex: _slctdindx,

        selectedItemColor: Appcolor.blueColor,
        unselectedItemColor: Colors.grey,
        backgroundColor: Appcolor.textfieldColor,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        iconSize: 30,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage('assets/icons/home.png')),
            label: 'home',
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage('assets/icons/category.png')),
            label: 'catgory',
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage('assets/icons/wishlist.png')),
            label: 'favourit',
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage('assets/icons/profile.png')),
            label: 'profil',
          ),
        ],
      ),
    );
  }
}
