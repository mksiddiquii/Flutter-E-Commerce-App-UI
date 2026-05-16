import 'package:e_commerce/screen/function.dart';
import 'package:e_commerce/screen/getstarted.dart';
import 'package:e_commerce/screen/signin.dart';
import 'package:flutter/material.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      drawer: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              accountName: const Text("Muhammad Kamran Siddiqui"),
              accountEmail: const Text("mksiddiquii@gmail.com"),
              currentAccountPicture: const CircleAvatar(
                backgroundImage: AssetImage("assets/images/kamran.JPG"),
              ),
              decoration: const BoxDecoration(color: Colors.blueAccent),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("HOME"),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => const GetStarted(),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.privacy_tip_outlined),
              title: const Text("Privacy"),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (context) => const SignIn()),
                );
              },
            ),
          ],
        ),
      ),
      appBar: AppBar(
        toolbarHeight: 60,
        backgroundColor: Colors.white,
        title: Image.asset(
          "assets/images/Logo1.png",
          height: 40,
          fit: BoxFit.cover,
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: CircleAvatar(
              backgroundImage: AssetImage("assets/images/kamran.JPG"),
              radius: 28,
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                suffixIcon: Icon(Icons.mic_none_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                labelText: "Search any Product",
                contentPadding: EdgeInsets.all(14),
                filled: true, // ← must be true
                fillColor: Colors.white,
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "All Featured",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    Container(
                      height: 30,
                      width: 60,
                      color: Colors.white,
                      child: Row(children: [Text("Sort"), Icon(Icons.sort)]),
                    ),
                    SizedBox(width: 20),
                    Container(
                      height: 30,
                      width: 60,
                      color: Colors.white,
                      child: Row(
                        children: [
                          Text("Filter"),
                          Icon(Icons.filter_alt_outlined),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Container(
              height: 100,
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  status(
                    "Beauty",
                    "https://cdn.pixabay.com/photo/2017/07/10/19/42/brush-2491235_1280.jpg",
                  ),
                  status(
                    "Fashion",
                    "https://cdn.pixabay.com/photo/2016/11/19/15/40/clothes-1839935_1280.jpg",
                  ),
                  status(
                    "Kids",
                    "https://cdn.pixabay.com/photo/2024/04/20/22/02/ai-generated-8709514_1280.png",
                  ),
                  status(
                    "Mens",
                    "https://media.istockphoto.com/id/1210584470/photo/menswear-store.jpg?s=1024x1024&w=is&k=20&c=s24qpTPvI-3KaVcGtfK3IjxJdJjYqWaSQL-M6Bu9DeU=",
                  ),
                  status(
                    "Womens",
                    "https://cdn.pixabay.com/photo/2020/05/19/10/05/opel-5190050_1280.jpg",
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      height: 250,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage("assets/images/banner.png"),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Deal Of the Day",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                  ),
                                  textAlign: TextAlign.left,
                                ),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.timer_outlined,
                                      color: Colors.white,
                                    ),
                                    Text(
                                      "22h 55m 20s remaining",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            ElevatedButton.icon(
                              onPressed: () {},

                              label: Text(
                                "View All",
                                style: TextStyle(color: Colors.white),
                              ),
                              icon: Icon(
                                Icons.arrow_forward,
                                color: Colors.white,
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                side: BorderSide(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 15),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            banner("assets/images/girl.jpg"),
                            banner("assets/images/shoe.jpg"),
                            banner("assets/images/girl.jpg"),
                            banner("assets/images/shoe.jpg"),
                            banner("assets/images/girl.jpg"),
                            banner("assets/images/shoe.jpg"),
                             banner("assets/images/girl.jpg"),
                            banner("assets/images/shoe.jpg"),
                            banner("assets/images/girl.jpg"),
                            banner("assets/images/shoe.jpg"),
                            banner("assets/images/girl.jpg"),
                            banner("assets/images/shoe.jpg")
                          ],
                        ),
                      ),
                    ),
                    Container(
                      height: 110,
                      width: double.infinity,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Container(
                              width: 130,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                    "assets/images/Rectangle56.png",
                                  ),
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                            Container(
                              width: 210,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                    "assets/images/specail offers.png",
                                  ),
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      height: 180,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage("assets/images/flatandheels.png"),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    SizedBox(height: 10,),
                    Container(
                      height: 80,
                      decoration: BoxDecoration(
                        color: Color(0xFFFD6E87),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Trading Product",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                  ),
                                  textAlign: TextAlign.left,
                                ),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.calendar_month_outlined,
                                      color: Colors.white,
                                    ),
                                    Text(
                                      "Last Date 16/05/2029",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            ElevatedButton.icon(
                              onPressed: () {},

                              label: Text(
                                "View All",
                                style: TextStyle(color: Colors.white),
                              ),
                              icon: Icon(
                                Icons.arrow_forward,
                                color: Colors.white,
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor:Color(0xFFFD6E87),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                side: BorderSide(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 15),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            banner1("assets/images/watch.jpg"),
                            banner1("assets/images/shoe1.png"),
                            banner1("assets/images/shoe2.jpg"),
                            banner1("assets/images/watch.jpg"),
                            banner1("assets/images/shoe1.png"),
                            banner1("assets/images/shoe2.jpg"),
                             banner1("assets/images/watch.jpg"),
                            banner1("assets/images/shoe1.png"),
                            banner1("assets/images/shoe2.jpg"),
                            banner1("assets/images/watch.jpg"),
                            banner1("assets/images/shoe1.png"),
                            banner1("assets/images/shoe2.jpg"),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      height: 280,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage("assets/images/hot sales.png"),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      height: 360,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage("assets/images/sales.png"),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (value) {},
        selectedItemColor: Colors.blue,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_work_outlined), label: "Home",),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "Wishlist",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.trolley), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.search_outlined), label: "Search"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Setting"),
          
        ],
      ),
    );
  }
}
