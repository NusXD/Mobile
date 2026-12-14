import 'package:material_ui/material_ui.dart';

void main() {
  //print("Hello World");
  runApp(Myapp());
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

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
  const MyHomepage({super.key});

  @override
  State<MyHomepage> createState() => _MyHomepageState();
}

class _MyHomepageState extends State<MyHomepage> {
  int Dog_count = 0;
  int Cat_count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Count Cat and Dog"),
        backgroundColor: Color.fromARGB(121, 44, 146, 172),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Select Cat or Dog",
              style: TextStyle(
                fontSize: 40,
                color: Color.fromARGB(255, 26, 162, 211),
              ),
            ),

            SizedBox(height: 20),

            Text(
              "Total: ${Dog_count + Cat_count}",
              style: TextStyle(
                fontSize: 20,
                color: Color.fromARGB(255, 26, 162, 211),
              ),
            ),

            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // DOG BUTTON
                FloatingActionButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => StatefulBuilder(
                        builder: (context, setDialogState) {
                          return Dialog(
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Image.network(
                                    'https://media1.tenor.com/m/DMaEP6ABORkAAAAd/dog-ai-ai-dog.gif',
                                    fit: BoxFit.contain,
                                  ),

                                  SizedBox(height: 12),

                                  Text(
                                    Dog_count.toString(),
                                    style: TextStyle(
                                      fontSize: 20,
                                      color: Color.fromRGBO(143, 28, 28, 1),
                                    ),
                                  ),

                                  SizedBox(height: 12),

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      FloatingActionButton(
                                        onPressed: () {
                                          setState(() {
                                            Dog_count--;
                                          });
                                          setDialogState(() {});
                                        },
                                        child: Icon(Icons.remove),
                                      ),

                                      SizedBox(width: 20),

                                      FloatingActionButton(
                                        onPressed: () {
                                          setState(() {
                                            Dog_count++;
                                          });
                                          setDialogState(() {});
                                        },
                                        child: Icon(Icons.add),
                                      ),
                                    ],
                                  ),

                                  SizedBox(height: 12),

                                  FloatingActionButton(
                                    onPressed: () {
                                      setState(() {
                                        Dog_count = 0;
                                      });
                                      setDialogState(() {});
                                    },
                                    child: Text("Reset"),
                                  ),

                                  SizedBox(height: 12),

                                  ElevatedButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text('ปิดหน้าต่าง'),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                  child: const Text(
                    "Dog",
                    style: TextStyle(
                      color: Color.fromRGBO(28, 161, 202, 1),
                      fontSize: 20,
                    ),
                  ),
                ),

                SizedBox(width: 30),

                // CAT BUTTON
                FloatingActionButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => StatefulBuilder(
                        builder: (context, setDialogState) {
                          return Dialog(
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Image.network(
                                    'https://media1.tenor.com/m/m3r_8NhxM9MAAAAd/cat-clapping-ai-cat-clapping.gif',
                                    fit: BoxFit.contain,
                                  ),

                                  SizedBox(height: 12),

                                  Text(
                                    Cat_count.toString(),
                                    style: TextStyle(
                                      fontSize: 20,
                                      color: Color.fromRGBO(143, 28, 28, 1),
                                    ),
                                  ),

                                  SizedBox(height: 12),

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      FloatingActionButton(
                                        onPressed: () {
                                          setState(() {
                                            Cat_count--;
                                          });
                                          setDialogState(() {});
                                        },
                                        child: Icon(Icons.remove),
                                      ),

                                      SizedBox(width: 20),

                                      FloatingActionButton(
                                        onPressed: () {
                                          setState(() {
                                            Cat_count++;
                                          });
                                          setDialogState(() {});
                                        },
                                        child: Icon(Icons.add),
                                      ),
                                    ],
                                  ),

                                  SizedBox(height: 12),

                                  FloatingActionButton(
                                    onPressed: () {
                                      setState(() {
                                        Cat_count = 0;
                                      });
                                      setDialogState(() {});
                                    },
                                    child: Text("Reset"),
                                  ),

                                  SizedBox(height: 12),

                                  ElevatedButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text('ปิดหน้าต่าง'),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                  child: const Text(
                    "Cat",
                    style: TextStyle(
                      color: Color.fromRGBO(28, 161, 202, 1),
                      fontSize: 20,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
