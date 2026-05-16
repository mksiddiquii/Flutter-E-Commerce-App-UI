import 'package:flutter/material.dart';
Widget status(name, url) {
  return Padding(
    padding: EdgeInsets.all(6.0),
    child: Column(
      children: [
        Container(
          height: 60,
          width: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(image: NetworkImage(url),fit: BoxFit.cover),
          ),
        ),
        SizedBox(height: 5),
        Text(name),
      ],
    ),
  );
}
Widget banner(add) {
  return Container(
    width: 180,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: Colors.grey.shade300),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 160,
          width: 170,
         decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(add), fit: BoxFit.contain),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Women Printed Kurta",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 5),
              Text(
                "Rs.1500",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    "Rs.2500",
                    style: TextStyle(
                      decoration: TextDecoration.lineThrough, 
                      color: Colors.grey,
                      fontSize: 13,
                    ),
                  ),
                  SizedBox(width: 6),
                  Text(
                    "40% Off",
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 6),
              Row(children: [
                Icon(Icons.star, size: 18, color: Colors.yellow),
                Icon(Icons.star, size: 18, color: Colors.yellow),
                Icon(Icons.star, size: 18, color: Colors.yellow),
                Icon(Icons.star, size: 18, color: Colors.yellow),
                Icon(Icons.star, size: 18, color: Colors.yellow),
                Text("59565",style: TextStyle(color: Colors.grey[600]),)
              ]
                
                ),
              
            ],
          ),
        ),
      ],
    ),
  );
}
Widget banner1(add) {
  return Container(
    width: 150,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: Colors.grey.shade300),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 130,
          width: 140,
         decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(add), fit: BoxFit.contain),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Zero smart watch ",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 5),
              Text(
                "Rs.1000",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    "Rs.2500",
                    style: TextStyle(
                      decoration: TextDecoration.lineThrough, 
                      color: Colors.grey,
                      fontSize: 13,
                    ),
                  ),
                  SizedBox(width: 6),
                  Text(
                    "50% Off",
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}