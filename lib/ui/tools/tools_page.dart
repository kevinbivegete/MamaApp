import 'package:flutter/material.dart';

class ToolsPage extends StatelessWidget {
  const ToolsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Tools'),  automaticallyImplyLeading: false,),
      body: Center(child: Text('Tools Page Content')),
    );
  }
}