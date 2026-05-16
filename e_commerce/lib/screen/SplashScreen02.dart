import 'dart:async';


import 'package:e_commerce/screen/spashScreen03.dart';
import 'package:flutter/material.dart';


class SplashScreen02 extends StatefulWidget {
  const SplashScreen02({super.key});

  @override
  State<SplashScreen02> createState() => _SplashScreen02State();
}

class _SplashScreen02State extends State<SplashScreen02> {
  @override
  void initState() {
    Timer(
      Duration(seconds: 5),
      () {
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (context) => const SplashScreen03()),
        );
      },
    );
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(height: 01,),
          Padding(
            padding: EdgeInsetsGeometry.all(12),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Row(
                  children: [
                    Text(
                      "1",
                      style: TextStyle(
                        fontSize: 24,
                        fontFamily: "Montserrat",
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "/3",
                      style: TextStyle(
                        fontSize: 24,
                        fontFamily: "Montserrat",
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[400],
                      ),
                    ),
                  ],
                ),
                Text(
                  "Skip",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold,
                    fontFamily: "Montserrat",
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(26.0),
            child: Column(
              children: [
                SizedBox(
                  height: 350,
                  width: double.infinity,
                  child: Image.asset("assets/images/splashscreen01.jpg",fit: BoxFit.scaleDown,),
                ),
                Text(
                  "Choose Products",
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900,
                    fontFamily: "Montserrat",
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  "Your task is to build an E-Commerce mobile application featuring product listings, cart, wishlist, user authentication, and checkout.",
                  textAlign:TextAlign.center,style: TextStyle(height: 2,wordSpacing:1.5,color:  Colors.grey[700],
                    fontFamily: "Montserrat",
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 24,),
          Padding(
            padding: EdgeInsetsGeometry.all(16),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
              Text(""),
                 Row(
                  children: [
                    Container(
                      height: 12,
                      width: 42,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(6),
                        color: Colors.black,
                      ),
                    ),SizedBox(width: 10,)
                    ,Container(
                      height: 12,width: 12,decoration: BoxDecoration(color: Colors.grey[400],shape: BoxShape.circle),
                    ),SizedBox(width: 10,),
                    Container(
                      height: 12,width: 12,decoration: BoxDecoration(color: Colors.grey[400],shape: BoxShape.circle),
                    )
                  ],
                 ),
                    
        
              Text(
                  "Next",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold,color: Colors.red),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
