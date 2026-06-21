import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {

  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();

}

class _HomePageState extends State<HomePage> {

  int index=0;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text("SpaceNews Core"),

      ),

      body: ListView.builder(

        itemCount: 10,

        itemBuilder: (context,i){

          return Card(

            margin: const EdgeInsets.all(10),

            child: ListTile(

              leading: const Icon(Icons.article),

              title: Text("News ${i+1}"),

              subtitle: const Text("Space News API"),

            ),

          );

        },

      ),

      bottomNavigationBar: BottomNavigationBar(

        currentIndex: index,

        onTap: (v){

          setState(() {

            index=v;

          });

        },

        items: const [

          BottomNavigationBarItem(

            icon: Icon(Icons.home),

            label: "Home",

          ),

          BottomNavigationBarItem(

            icon: Icon(Icons.favorite),

            label: "Favorite",

          ),

          BottomNavigationBarItem(

            icon: Icon(Icons.notifications),

            label: "Notification",

          ),

          BottomNavigationBarItem(

            icon: Icon(Icons.person),

            label: "Profile",

          ),

        ],

      ),

    );

  }

}