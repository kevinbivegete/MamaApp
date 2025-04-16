import 'package:flutter/material.dart';

class ArticlesPage extends StatelessWidget {
  const ArticlesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Articles'),  automaticallyImplyLeading: false,),
      body: Center(child: Text('Articles Page Content')),
    );
  }
}