import 'package:flutter/material.dart';

class RecoverPassword extends StatelessWidget {
  const RecoverPassword({super.key});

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
              "Forgot\nPassword? ",
              style: TextStyle(fontSize: 36, fontWeight: FontWeight.w900),
            ),
            SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.mail),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                labelText: "Enter your email address",
                contentPadding: EdgeInsets.all(22),
                filled: true, // ← must be true
                fillColor: Colors.grey.shade100,
              ),
            ),
            SizedBox(height: 30),
            RichText(
              textScaler: TextScaler.linear(textScaleFactor),
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "* ",
                    style: TextStyle(color: Colors.red, fontSize: 14),
                  ),
                  TextSpan(
                    text:
                        "We will send you a message to set or reset your new password",
                    style: TextStyle(color: Colors.grey[700], fontSize: 14),
                  ),
                ],
              ),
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
              child: Text(
                "Submit",
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 70),
          ],
        ),
      ),
    );
  }
}
