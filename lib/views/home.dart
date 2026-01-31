import 'package:flutter/material.dart';
import 'package:watch_hub/widgets/logos.dart';

class Home_Screen extends StatelessWidget {
  const Home_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'assets/images/logo1.png',
                    height: 100,
                  ),
                  Spacer(),
                  IconButton(onPressed: () {}, icon: Icon(Icons.search)),
                  IconButton(
                      onPressed: () {}, icon: Icon(Icons.shopping_bag_outlined))
                ],
              ),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Explore Watches',
                  style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 20),
                ),
                SizedBox(
                  height: 10,
                ),
                ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      'assets/images/banner.png',
                      width: double.infinity,
                      height: 150,
                      fit: BoxFit.cover,
                    ))
              ],
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Container(
              color: Colors.white,
              child: Column(
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 16),
                        child: Text(
                          'Categories',
                          style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 20),
                        ),
                      ),
                      Spacer(),
                      TextButton(
                          onPressed: () {},
                          child: Text(
                            'View All',
                            style: TextStyle(color: Colors.black),
                          )),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  SizedBox(
                    height: 80,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        categoryBox(
                            'assets/images/logo_images/rolex.png', 'Rolex'),
                        categoryBox(
                            'assets/images/logo_images/rolex.png', 'Rolex'),
                        categoryBox(
                            'assets/images/logo_images/rolex.png', 'Rolex'),
                        categoryBox(
                            'assets/images/logo_images/rolex.png', 'Rolex'),
                        categoryBox(
                            'assets/images/logo_images/rolex.png', 'Rolex'),
                        categoryBox(
                            'assets/images/logo_images/rolex.png', 'Rolex'),
                        categoryBox(
                            'assets/images/logo_images/rolex.png', 'Rolex'),
                        categoryBox(
                            'assets/images/logo_images/rolex.png', 'Rolex'),
                      ],
                    ),
                  )
                ],
              ))
        ],
      ),
    );
  }
}
