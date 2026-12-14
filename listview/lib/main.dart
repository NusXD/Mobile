import 'package:flutter/material.dart';

import 'foodMenu.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: '6806022511030'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Foodmenu> menu = [
    Foodmenu("กะเพราไก่", 50),
    Foodmenu("กะเพราหมู", 70),
    Foodmenu("กะเพราเนื้อ", 60),
    Foodmenu("ก๋วยเตี๋ยว", 60),
    Foodmenu("ราดหน้า", 40),
    Foodmenu("ข้าวผัดหมู", 50),
    Foodmenu("ข้าวผัดกุ้ง", 65),
    Foodmenu("ผัดซีอิ๊วหมู", 55),
    Foodmenu("ผัดไทยกุ้งสด", 70),
    Foodmenu("ส้มตำไทย", 45),
    Foodmenu("ส้มตำปูปลาร้า", 50),
    Foodmenu("ลาบหมู", 60),
    Foodmenu("ต้มยำกุ้ง", 120),
    Foodmenu("แกงเขียวหวานไก่", 65),
    Foodmenu("พะแนงหมู", 60),
    Foodmenu("ข้าวหมูแดง", 50),
    Foodmenu("ข้าวหมูกรอบ", 60),
    Foodmenu("ข้าวมันไก่", 50),
    Foodmenu("ข้าวขาหมู", 55),
    Foodmenu("หมูกระเทียม", 55),
    Foodmenu("ไก่ทอด", 50),
    Foodmenu("ต้มจืดเต้าหู้หมูสับ", 50),
  ];

  @override
  Widget build(BuildContext context) {
    int totalPrice = menu.fold(0, (sum, item) => sum + item.price);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: ListView.builder(
        itemCount: menu.length + 1,
        itemBuilder: (BuildContext context, int index) {
          if (index == 0) {
            return ListTile(
              title: Text(
                "ร้านนี้มี ${menu.length} เมนู , รวมราคาทุกเมนู เท่ากับ $totalPrice บาท",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          }

          Foodmenu food = menu[index - 1];

          return ListTile(
            leading: CircleAvatar(child: Text("$index")),
            title: Text("เมนูที่ $index"),
            subtitle: Text(
              "${food.name} ราคา ${food.price}",
              style: const TextStyle(
                fontSize: 20,
                color: Color.fromRGBO(188, 181, 40, 1),
              ),
            ),
          );
        },
      ),
    );
  }
}
