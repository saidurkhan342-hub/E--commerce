import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:note_pad/screens/person_screen.dart';
import 'package:note_pad/screens/search_screen.dart';
import 'package:note_pad/screens/shopping_screen.dart';
import 'package:note_pad/screens/home_screen.dart';
import 'package:note_pad/utils/All_colors.dart';
import 'package:note_pad/utils/All_icons.dart';

class BottomNavBarScreen extends StatefulWidget {
  const BottomNavBarScreen({super.key});

  @override
  State<BottomNavBarScreen> createState() => _BottomNavBarScreenState();
}

class _BottomNavBarScreenState extends State<BottomNavBarScreen> {

  TextEditingController _textCLR=TextEditingController();
  TextEditingController _descriptionCLR=TextEditingController();

  List<Widget> pages=[HomeScreen(),ShoppingScreen(),SearchScreen(),PersonScreen()];
  int  _currentIndex=0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        mini: true,
         child: Icon(AllIcons.addIcon,color: AllColors.writeColor),
         backgroundColor: AllColors.brownColor,

        onPressed:(){
          _showAlertDialog( context);
        }),

    bottomNavigationBar: GNav(
        tabBorderRadius: 5,
        curve: Curves.easeOutExpo,
        duration: Duration(milliseconds: 200),
        gap: 8,
        color: AllColors.writeColor.withOpacity(0.5),
        activeColor:AllColors.writeColor,
        iconSize: 24,
       tabBackgroundColor:Colors.transparent,
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        backgroundColor: AllColors.brownColor,
        selectedIndex: _currentIndex,
        onTabChange: (value){
          setState(() {
            _currentIndex=value;
          });
        },
        tabs: [
          GButton(
            icon: AllIcons.homeIcon,
            text: 'home',
          ),
         GButton(
            icon: AllIcons.shoppingIcon,
            text: 'shopping',
          ),
          GButton(
            icon: AllIcons.searchIcon,
            text: 'search',
          ),
          GButton(
            icon: AllIcons.personIcon,
            text: 'person',
          ),

        ]
    ),
      body: pages[_currentIndex],
    );
  }
  void _showAlertDialog (BuildContext context){
    showDialog(context: context, builder: (BuildContext context){
      return Center(
        child: SingleChildScrollView(
          child: AlertDialog(
            title: Text(" E-Commerce App"),
              content: Column(
                  children: [
                    TextField(
                        controller: _textCLR,
                      decoration: InputDecoration(
                        hintText: 'Enter a title'
                      ),
                    ),
                    TextField(
                      controller: _descriptionCLR,
                      decoration: InputDecoration(
                          hintText: 'Enter a Description '
                      ),
                    )
                  ],
              ),
            actions:[
              TextButton(onPressed: (){}, child: Text( "cencel"),
              style: TextButton.styleFrom(
                backgroundColor: AllColors.redColor,
                foregroundColor: AllColors.writeColor,
              ),
              ),
              TextButton(onPressed: (){}, child: Text( "save"),
                style: TextButton.styleFrom(
                  backgroundColor: AllColors.brownColor,
                  foregroundColor: AllColors.writeColor,
                ),
              ),
            ]
          ),
        ),
      );
    });
  }
}

