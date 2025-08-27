import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title: 'OLX Clone',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget{
  final products = [
    {'name': 'iPhone 13', 'price': 9000000},
    {'name': 'Motorcycle', 'price': 15000000},
  ];

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text('OLX Clone')),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index){
          final p = products[index];
          return ListTile(
            title: Text(p['name']!),
            subtitle: Text('Rp ${p['price']}'),
            onTap: () {},
          );
        }
      ),
    );
  }
}

