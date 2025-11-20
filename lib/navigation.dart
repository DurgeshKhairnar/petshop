import 'package:flutter/material.dart';
import 'package:petshop/view/addTocart.dart';
import 'package:petshop/view/clinic_v.dart';
import 'package:petshop/view/home.dart';

class Nav extends StatefulWidget {
  const Nav({super.key});
  @override
  State<Nav> createState() => _Nav();
}

class _Nav extends State<Nav> {
  int _currentIndex = 0;
  List<Widget> _pages = [];
  @override
  void initState(){
   super.initState();
   _pages = [
    Home(),
    ClinicV(),
    Cart(),
   ];
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      body:IndexedStack(
        index:_currentIndex,
        children:_pages,
      ),
      bottomNavigationBar:Stack(
        children:[ 
          BottomNavigationBar(
          backgroundColor:Colors.white,
          type:BottomNavigationBarType.fixed,
          fixedColor:Colors.deepOrange,
          unselectedItemColor:Colors.grey,
          iconSize:30,
          currentIndex:_currentIndex,
          onTap:(value) {
            setState(() {
              _currentIndex = value;
            },);
          },
          items: [
          BottomNavigationBarItem(
            icon:Icon(Icons.home,size:20),
            label:"Home"
          ),
           BottomNavigationBarItem(
            icon:Icon(Icons.medical_services_outlined,size:20),
            label:"Clinic",
          ),
           BottomNavigationBarItem(
            icon:Icon(Icons.shopping_cart,size:20),
            label:"Cart",
          ),
          //  BottomNavigationBarItem(
          //   icon:Icon(Icons.pets,size:20),
          //   label:"PetProfile",
          // ),
        ]),
      ])
    );
  }
}