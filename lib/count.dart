import 'package:flutter/material.dart';

class Count extends StatefulWidget {
  Count({super.key});



  @override
  State<Count> createState() => _CountState();
}

class _CountState extends State<Count> {

  int countValue=0; //funtion
  void incrimentCount(){
    setState(() {
      countValue = countValue + 1;
    });
  }

  void decrimentCount(){
    setState(() {
      countValue =countValue - 1;
    });
  }

  void resetCount(){
    setState(() {
      countValue = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("$countValue",
              style: TextStyle(color: Colors.black,
                  fontSize: 18,fontWeight: FontWeight.w600),),
            SizedBox(height: 20,),
            ElevatedButton(
              onPressed: (){
                incrimentCount();

              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green,foregroundColor: Colors.white),
              child: Text("+",
                style: TextStyle(color: Colors.black,
                    fontSize: 22,fontWeight: FontWeight.w600),),),
            SizedBox(height: 10,),
            ElevatedButton(
              onPressed: (){
                if(countValue > 0) {
                  decrimentCount();
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red,foregroundColor: Colors.white),
              child: Text("-",
                style: TextStyle(color: Colors.black,
                    fontSize: 22,fontWeight: FontWeight.w600),),),
            SizedBox(height: 10,),
            ElevatedButton(
              onPressed: (){
                resetCount();
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.yellow,foregroundColor: Colors.white),
              child: Text("Reset",
                style: TextStyle(color: Colors.black,
                    fontSize: 22,fontWeight: FontWeight.w600),),),
          ],
        ),

      ),
    );
  }
}
