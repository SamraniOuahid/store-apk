import 'package:flutter/material.dart';

class ItemDetails extends StatefulWidget {
  final data;
  const ItemDetails({super.key, this.data});

  @override
  State<ItemDetails> createState() => _ItemDetailsState();
}

class _ItemDetailsState extends State<ItemDetails> {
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
      endDrawer: Drawer(),
      appBar: AppBar(
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopify_outlined),
            Text(
              'Shop ',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            Text(
              'Ouahid',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.grey[200],
      ),
      body: ListView(
        children: [
          Hero(
            tag: widget.data['title'],
            child: Image.asset(widget.data['image']),
          ),
          Container(
            child: Text(
              widget.data['title'],
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ),
          Container(
            child: Text(
              widget.data['desc'],
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[700]),
            ),
          ),

          Container(
            margin: EdgeInsets.only(top: 10, bottom: 30),
            child: Text(
              widget.data['prix'],
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.orange,
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Text('Color: '),
              SizedBox(width: 10),
              Container(
                height: 20,
                width: 20,
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.orange, width: 3),
                ),
              ),
              Text(' Grey'),
              SizedBox(width: 20),
              Container(
                height: 20,
                width: 20,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              Text(' Black'),
            ],
          ),
          Container(
            margin: EdgeInsets.only(top: 20),

            child: Text('Size:    39 35 40 41', textAlign: TextAlign.center),
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 80, vertical: 20),
            child: MaterialButton(
              padding: EdgeInsets.symmetric(vertical: 15),

              color: Colors.black,
              textColor: Colors.white,

              onPressed: () => {},
              child: Text("+ Add to Cart"),
            ),
          ),
        ],
      ),
    );
  }
}
