import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutterapps/count.dart';

void main(){
  runApp(Myapp());
}
class Myapp extends StatelessWidget {
  const Myapp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Count(),
    );
  }

}
class HomeActivity extends StatelessWidget{
   HomeActivity({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("hello"),
      ),
      body: AppBar(),

    );
  }

}