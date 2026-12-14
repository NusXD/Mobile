import 'package:material_ui/material_ui.dart';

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
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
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
    List<Widget> data = [];

    data.add(
      const Text(
        'List กดปุ่ม จำนวนกี่ครั้งแล้ว ',
        style: TextStyle(color: Color.fromRGBO(103, 182, 185, 1), fontSize: 30),
      ),
    );
    data.add(
      Text(
        '$number',
        style: TextStyle(color: Color.fromRGBO(123, 23, 123, 1), fontSize: 60),
      ),
    );

    data.add(Text("เพิ่มข้อมูล 1"));
    data.add(Text("เพิ่มข้อมูล 2"));
    for (int i = 1; i <= number; i++) {
      data.add(Text("เพิ่มข้อมูลจาก For รอบที่ $i"));
    }
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(mainAxisAlignment: .center, children: data),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
