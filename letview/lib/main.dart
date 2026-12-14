import 'package:material_ui/material_ui.dart';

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
    Foodmenu("กะเพราไก่", "50 บาท"),
    Foodmenu("กะเพราหมู", "70 บาท"),
    Foodmenu("กะเพราเนื้อ", "60 บาท"),
    Foodmenu("ก๋วยเตี๋ยว", "60 บาท"),
    Foodmenu("ราดหน้า", "40 บาท"),
  ];
  int number = 0;

  void _incrementCounter() {
    setState(() {
      number++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),

      body: Center(
        child: ListView.builder(
          itemCount: 10,
          itemBuilder: (BuildContext context, int index) {
            Foodmenu food = menu[index];
            return ListTile(
              title: Text("เมนูที่ ${index + 1}"),
              subtitle: Text(
                food.name + "่ราคา" + food.price,
                style: TextStyle(
                  fontSize: 20,
                  color: Color.fromRGBO(188, 181, 40, 1),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
