import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:yoga_group/screens/home_screen.dart';
import 'package:yoga_group/screens/profile_screen.dart';
import 'package:yoga_group/utils/screen_size.dart';

class CustomNavbar extends StatefulWidget {
  const CustomNavbar({super.key});

  @override
  State<CustomNavbar> createState() => _CustomNavbarState();
}

class _CustomNavbarState extends State<CustomNavbar> {
  int _selectedIndex = 0;

  List<Widget> _pageList =[
    HomeScreen(),
    Center(child: Text("Menu"),),
    Center(child: Text("Graph"),),
    ProfileScreen()
  ];

  // page slection function
  void _selectPage(int index){
    setState(() {
      _selectedIndex = index;
    });
  }

  // Nav item widget
  Widget _buildNavItem(String icon, int index){
    return GestureDetector(
      onTap: (){_selectPage(index);},
      child: Container(
        padding: EdgeInsets.all(20),
        height: AppMedia.height(context) * 0.08,
        width: AppMedia.width(context) * 0.2,
        decoration: BoxDecoration(
            color: _selectedIndex == index? Colors.white :Colors.transparent ,
            shape: BoxShape.circle
        ),
        child: SvgPicture.asset(icon, color: _selectedIndex == index ? Colors.black : Colors.white,),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: _pageList[_selectedIndex],
      bottomNavigationBar: SafeArea(
          child: Container(
            color: Colors.transparent,
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 30),
              padding: EdgeInsets.symmetric(horizontal: 1, vertical: 0),
              height: AppMedia.height(context) * 0.09,
              width: AppMedia.width(context) ,
              decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(55)
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildNavItem("assets/icons/home.svg", 0),
                  _buildNavItem("assets/icons/menu.svg", 1),
                  _buildNavItem("assets/icons/chart.svg", 2),
                  _buildNavItem("assets/icons/profile.svg", 3),

                ],
              ),
            ),
          )
      )
    );
  }
}
