import 'package:advanced_salomon_bottom_bar/advanced_salomon_bottom_bar.dart';
import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:movio/core/constants/colors.dart';
import 'package:movio/presentation/explore_page.dart';
import 'package:movio/presentation/home_page.dart';
import 'package:movio/presentation/like_page.dart';


class RotePage extends StatefulWidget {
  const RotePage({super.key});

  @override
  State<RotePage> createState() => _RotePageState();
}

class _RotePageState extends State<RotePage> {
  var _currentIndex = 1;
  final List<Widget> _pages = [HomePage(), ExplorePage(), LikePage()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: blackColor,
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(80,  0, 80, 30),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: AdvancedSalomonBottomBar(
            selectedItemColor: yellowcolor,
            backgroundColor: greyColor900,
            currentIndex: _currentIndex,
            onTap: (index) => setState(() => _currentIndex = index),
            items: [
              /// Home
              AdvancedSalomonBottomBarItem(
                icon: Icon(EvaIcons.tv),
                title: Text("Home"),
                selectedColor: yellowcolor,
                
              ),
          
              /// Search
              AdvancedSalomonBottomBarItem(
                icon: Icon(EvaIcons.searchOutline),
                title: Text("Search"),
                selectedColor: yellowcolor,
              ),
          
              /// Likes
              AdvancedSalomonBottomBarItem(
                icon: Icon(EvaIcons.heart),
                title: Text("Likes"),
                selectedColor: yellowcolor,
              ),
            ],
          ),
        ),
      ),
      body: _pages[_currentIndex],
    );
  }
}
