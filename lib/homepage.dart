import 'package:flutter/material.dart';
import 'package:flutter_application_1/animation.dart';
import 'package:flutter_application_1/details.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  List categories = [
    {"iconname": Icons.laptop, "title": "Laptop"},
    {"iconname": Icons.phone_android, "title": "Mobile"},
    {"iconname": Icons.electric_bike, "title": "Bike"},
    {"iconname": Icons.card_giftcard_sharp, "title": "Gift"},
    {"iconname": Icons.laptop, "title": "Laptop"},
    {"iconname": Icons.phone_android, "title": "Mobile"},
    {"iconname": Icons.electric_bike, "title": "Bike"},
    {"iconname": Icons.card_giftcard_sharp, "title": "Gift"},
  ];
  List products = [
    {
      "title": "Casque Oraimo",
      "desc": "description of casque",
      "prix": "340\$",
      "image": "images/casque.png",
    },
    {
      "title": "Watch Veco",
      "desc": "description of watch",
      "prix": "999\$",
      "image": "images/watch.png",
    },
    {
      "title": "Pc Gamer",
      "desc": "description of casque",
      "prix": "340\$",
      "image": "images/pc.png",
    },
    {
      "title": "Casque Oraimo1",
      "desc": "description of casque",
      "prix": "340\$",
      "image": "images/casque.png",
    },
    {
      "title": "Watch Veco1",
      "desc": "description of watch",
      "prix": "999\$",
      "image": "images/watch.png",
    },
    {
      "title": "Pc Gamer1",
      "desc": "description of casque",
      "prix": "340\$",
      "image": "images/pc.png",
    },
    {
      "title": "Casque Oraimo2",
      "desc": "description of casque",
      "prix": "340\$",
      "image": "images/casque.png",
    },
    {
      "title": "Watch Veco2",
      "desc": "description of watch",
      "prix": "999\$",
      "image": "images/watch.png",
    },
    {
      "title": "Pc Gamer2",
      "desc": "description of casque",
      "prix": "340\$",
      "image": "images/pc.png",
    },
    {
      "title": "Casque Oraimo12",
      "desc": "description of casque",
      "prix": "340\$",
      "image": "images/casque.png",
    },
    {
      "title": "Watch Veco12",
      "desc": "description of watch",
      "prix": "999\$",
      "image": "images/watch.png",
    },
    {
      "title": "Pc Gamer12",
      "desc": "description of casque",
      "prix": "340\$",
      "image": "images/pc.png",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        iconSize: 40,
        selectedItemColor: Colors.orange,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            label: 'shop',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_2_outlined),
            label: 'acount',
          ),
        ],
      ),
      body: Container(
        padding: EdgeInsets.all(20),
        child: ListView(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.search, color: Colors.blueAccent),
                      hintText: 'Search',
                      border: InputBorder.none,
                      fillColor: Colors.grey[200],
                      filled: true,
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.only(left: 20),
                  child: Icon(Icons.menu, size: 40),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.only(top: 30, bottom: 10),
              child: Text(
                'Categories',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ),

            Container(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                itemCount: categories.length,
                itemBuilder: (context, i) {
                  return Container(
                    margin: EdgeInsets.only(right: 20),
                    child: Column(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Icon(categories[i]["iconname"], size: 40),
                          padding: EdgeInsets.all(15),
                        ),
                        Text(
                          categories[i]["title"],
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[800],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                'Best Selling',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ),
            GridView.builder(
              itemCount: products.length,
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: 240,
              ),
              itemBuilder: (context, i) {
                return FadeInAnimation(
                  delay: i * 200, 
                  child: InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => ItemDetails(data: products[i]),
                        ),
                      );
                    },
                    child: Card(
                      margin: EdgeInsets.all(7),
                      child: Column(
                        children: [
                          Expanded(
                            child: Container(
                              color: Colors.grey[200],
                              child: Hero(
                                tag: products[i]['title'],
                                child: Image.asset(products[i]['image']),
                              ),
                            ),
                          ),
                          Container(height: 15),
                          Text(
                            products[i]['title'],
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            products[i]['desc'],
                            style: TextStyle(color: Colors.grey),
                          ),
                          Text(
                            products[i]['prix'],
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.orange,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
