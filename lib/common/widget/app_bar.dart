import 'package:flutter/material.dart';

class AppBar_top extends StatelessWidget implements PreferredSizeWidget{
  final Widget? title;
  const AppBar_top({
    this.title,
    super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      title: title ?? Text(' '),
      centerTitle: true,
    leading: Container(
  margin: EdgeInsets.all(8),
  decoration: BoxDecoration(
    color: const Color.fromARGB(255, 26, 25, 25).withOpacity(0.13),
    shape: BoxShape.circle,
  ),
  child: IconButton(
    onPressed: () {
      Navigator.pop(context);
    },
    icon: Icon(
      Icons.arrow_back_ios_new,
      color: const Color.fromARGB(255, 255, 254, 254),
    ),
  ),
),
      );
  }
  
  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}