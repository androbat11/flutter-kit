import 'package:flutter/material.dart';

class Home extends StatelessWidget {

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBarWidget(),
      body: Text('X'),
    );
  }
}

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context){
    return AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          "GeeksforGeeks",
          style: TextStyle(color: Colors.white)
        ),
    );
  }
}

