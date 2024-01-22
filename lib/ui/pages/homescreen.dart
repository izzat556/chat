// ignore_for_file: unused_element

import 'package:chat/helpers.dart';
import 'package:chat/ui/components/widgets/avatar.dart';
import 'package:chat/ui/models_UI/color.dart';
import 'package:chat/ui/pages/calls_page.dart';
import 'package:chat/ui/pages/contacts_pages.dart';
import 'package:chat/ui/pages/message_page.dart';
import 'package:chat/ui/pages/notifications_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

final ValueNotifier<int> pageindex = ValueNotifier(0);
final ValueNotifier<String> title = ValueNotifier("Message");

class _HomeScreenState extends State<HomeScreen> {
  final pages = [
    const Message_page(),
    const Notification_page(),
    const Calls_page(),
    const Contacts_page(),
  ];

  var index = 0;
  final pagetitle = const[
    "Message",
    "Notifications",
    "Calls",
    "Contacts",
  ];

   void _onNavigationItemSelected(index){
    title.value = pagetitle[index];
    pageindex.value = index;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          actions: [Padding(
            padding: const EdgeInsets.only(right:18.0),
            child: Avatar.small(url: Helpers.randomPictureUrl(),),
          )],
          centerTitle: true,
          backgroundColor: Colors.black26,
          title: ValueListenableBuilder(
            valueListenable: title,
            builder: (BuildContext context,String value,_){
              return Text(
              value,
              style: 
              const TextStyle(
                fontWeight: FontWeight.bold, 
                fontSize: 16
                ),
            );
            },
          ),
        ),
        body: ValueListenableBuilder(
            valueListenable: pageindex,
            builder: (BuildContext context, int value, _) {
              return pages[value];
            }),
        bottomNavigationBar: _BottomNavigationBar(
          onItemSelected: _onNavigationItemSelected,
        ),
      ),
    );
  }
 
}

class _BottomNavigationBar extends StatefulWidget {
  const _BottomNavigationBar({super.key, required this.onItemSelected});

  final ValueChanged<int> onItemSelected;

  @override
  State<_BottomNavigationBar> createState() => _BottomNavigationBarState();
}

class _BottomNavigationBarState extends State<_BottomNavigationBar> {
  var selectedIndex = 0;

  void handleItemSelected(int index) {
    setState(() {
      selectedIndex = index;
    });
    widget.onItemSelected(index);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: true,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavigationBarItem(
            isSelected: (selectedIndex == 0),
            onTap: handleItemSelected,
            lable: 'messaging',
            icon: CupertinoIcons.bubble_left_bubble_right_fill,
            index: 0,
          ),
          _NavigationBarItem(
            isSelected: (selectedIndex == 1),
            onTap: handleItemSelected,
            lable: 'Notifications',
            icon: CupertinoIcons.bell_solid,
            index: 1,
          ),
          _NavigationBarItem(
            isSelected: (selectedIndex == 2),
            onTap: handleItemSelected,
            lable: 'Calls',
            icon: CupertinoIcons.phone_fill,
            index: 2,
          ),
          _NavigationBarItem(
            isSelected: (selectedIndex == 3),
            onTap: handleItemSelected,
            lable: 'Contacts',
            icon: CupertinoIcons.person_fill,
            index: 3,
          ),
        ],
      ),
    );
  }
}

class _NavigationBarItem extends StatelessWidget {
  const _NavigationBarItem(
      {super.key,
      required this.lable,
      required this.icon,
      required this.onTap,
      required this.index,
      this.isSelected = false});

  final String lable;
  final IconData icon;
  final int index;
  final ValueChanged<int> onTap;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        onTap(index);
      },
      child: SizedBox(
        height: 70,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 20,
              color: isSelected ? AppColors.secondary : null,
            ),
            const SizedBox(
              height: 8,
            ),
            Text(
              lable,
              style: isSelected
                  ? const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: AppColors.secondary)
                  : const TextStyle(fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}
