import 'package:material_ui/material_ui.dart';

void main() {
  //print("Hello World");
  runApp(Myapp());
}

class Myapp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "My app",
      home: const MyHomepage(),
    );
  }
}

class MyHomepage extends StatefulWidget {
  const new({super.key});

  @override
  State<MyHomepage> createState() => _MyHomepageState();
}

class _MyHomepageState extends State<MyHomepage> {
  int number = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Hello World")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "This's Body",
              style: TextStyle(
                fontSize: 40,
                color: Color.fromARGB(255, 26, 162, 211),
              ),
            ),

            Image(
              image: NetworkImage(
                "https://cdn.theatlantic.com/thumbor/viW9N1IQLbCrJ0HMtPRvXPXShkU=/0x131:2555x1568/976x549/media/img/mt/2017/06/shutterstock_319985324/original.jpg",
              ),
            ),

            Text(
              "Meoww",
              style: TextStyle(
                fontSize: 40,
                color: Color.fromARGB(255, 26, 162, 211),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
