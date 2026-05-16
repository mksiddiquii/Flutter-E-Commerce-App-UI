import 'package:e_commerce/screen/mainpage.dart';
import 'package:flutter/material.dart';

class GetStarted extends StatelessWidget {
  const GetStarted({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
          height: double.infinity,
          width: double.infinity,
          
          decoration: BoxDecoration(
            // color: Colors.blue,
            image: DecorationImage(
              image: AssetImage("assets/images/getstarted.png"),
              fit: BoxFit.fill,
              // opacity: 100
            ),
          ),
        ),Positioned(
          bottom: 0,
          child: Padding(
            padding: const EdgeInsets.all(78.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("You Want\nAuthentic ,here\nyou go!",style: TextStyle(fontSize: 26,color: Colors.white,fontWeight: FontWeight.bold),textAlign: TextAlign.center,),
                SizedBox(height: 10,),
                Text("Find it here, buy it now!",style: TextStyle(color: Colors.grey[200]),),
                SizedBox(height: 30,),
                Container(
              height: 50,
              width: 320,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Color(0xFFF83758),
              ),

              alignment: Alignment.center,
              child: GestureDetector(onTap: () {
                 Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (context) => const MainPage(),
                            ),
                          );
              },
                child: Text(
                  "Get Started",
                  style: TextStyle(
                    fontSize: 22,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
              ],
            ),
            
          ),)
        ],
      ),
    );
  }
}