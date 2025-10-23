import 'package:flutter/material.dart';

class MyListTile extends StatefulWidget {
  const MyListTile({super.key});

  @override
  State<MyListTile> createState() => _MyListTileState();
}

class _MyListTileState extends State<MyListTile> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 58, 87, 183)),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('List Tile Example'),
        ),
        body: ListView(
          children: const [
            ListTile(
              leading: Icon(Icons.person, color: Colors.blue,),
              title: Text('Abu Bakr'),
              subtitle: Text('Subtitle for Abu Bakr'),
              trailing: Icon(Icons.phone, color: Colors.blue,), 
            ),
            ListTile(
              leading: Icon(Icons.photo_album,color: Colors.red,),
              title: Text('Album'),
              subtitle: Text('Subtitle for Album'),
              trailing: Icon(
                Icons.arrow_forward,
                color: Colors.red,
                ),
            ),
            ListTile(
              leading: Icon(Icons.phone),
              title: Text('Phone'),
              subtitle: Text('Subtitle for Phone'),
              trailing: Icon(Icons.arrow_forward),
            ),
          ],
        ),
      ),
    );
  }
}