import 'package:e_commerce/screen/accountcreate.dart';
import 'package:e_commerce/screen/getstarted.dart';
import 'package:e_commerce/screen/recoverpassword.dart';
import 'package:flutter/material.dart';

class SignIn extends StatelessWidget {
  const SignIn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Welcome\nBack! ",
              style: TextStyle(fontSize: 36, fontWeight: FontWeight.w900),
            ),
            SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                labelText: "Username & Email",
                contentPadding: EdgeInsets.all(22),
                filled: true, // ← must be true
                fillColor: Colors.grey.shade100,
              ),
            ),
            SizedBox(height: 30),
            TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                prefixIcon: Icon(Icons.lock),
                suffixIcon: Icon(Icons.visibility_outlined),
                labelText: "Password",
                contentPadding: EdgeInsets.all(22),
                filled: true, // ← must be true
                fillColor: Colors.grey.shade100,
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                 GestureDetector(
                  onTap: () {
                     Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (context) => const RecoverPassword(),
                            ),
                          );
                  },
                  child: Text("Forgot Passord?", style: TextStyle(color: Colors.red))),
              ],
            ),
            SizedBox(height: 35),
            Container(
              height: 60,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Color(0xFFF83758),
              ),

              alignment: Alignment.center,
              child: GestureDetector(
                onTap: () {
                   Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (context) => const GetStarted(),
                            ),
                          );
                },
                child: Text(
                  "Login",
                  style: TextStyle(
                    fontSize: 22,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: 70),
            Container(
              child: Column(
                children: [
                  Text("-OR Continue with-"),
                  SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 65,
                          width: 65,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image: AssetImage("assets/images/Google.png"),
                            ),
                            color: Colors.pink[50],
                            border: Border.all(
                              color: Color(0xFFF83758),
                              width: 1,
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Container(
                          height: 65,
                          width: 65,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image: AssetImage("assets/images/apple.png"),
                            ),

                            color: Colors.pink[50],
                            border: Border.all(
                              color: Color(0xFFF83758),
                              width: 1,
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Container(
                          height: 65,
                          width: 65,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image: AssetImage("assets/images/facebook.png"),
                            ),
                            color: Colors.pink[50],
                            border: Border.all(
                              color: Color(0xFFF83758),
                              width: 1,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Create An Account",
                        style: TextStyle(fontSize: 18, color: Colors.grey[700]),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (context) => const AccountCreate(),
                            ),
                          );
                        },
                        child: Text(
                          "  Sign Up",
                          style: TextStyle(
                            fontSize: 18,
                            color: Color(0xFFF83758),
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.red,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
