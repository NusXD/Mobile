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
            return ListTile(title: Text("เมนูที่ $index"));
          },
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }

  List<Widget> getData(int countnumber) {
    List<Widget> data = [];

    data.add(
      const Text(
        'List กดปุ่ม จำนวนกี่ครั้งแล้ว',
        textAlign: TextAlign.center,
        style: TextStyle(color: Color.fromRGBO(103, 182, 185, 1), fontSize: 30),
      ),
    );

    data.add(
      Text(
        '$countnumber',
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Color.fromRGBO(123, 23, 123, 1),
          fontSize: 60,
        ),
      ),
    );

    for (int i = 1; i <= countnumber; i++) {
      var menu = ListTile(
        title: Text(
          "เมนูที่ $i",
          style: const TextStyle(
            fontSize: 20,
            color: Color.fromRGBO(122, 24, 52, 1),
          ),
        ),
        subtitle: Text("รายละเอียดของเมนูที่ $i คือ "),
      );

      data.add(menu);
    }

    return data;
  }
}
