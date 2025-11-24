import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(couter());
}

class couter extends StatefulWidget {
  const couter({super.key});

  @override
  State<couter> createState() => _couterState();
}

class _couterState extends State<couter> {
  int count = 0;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "Pokpong Pathumdamrong",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          centerTitle: true,
          backgroundColor: Colors.blue.shade700,
          elevation: 10,
        ),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.blue.shade50, Colors.purple.shade50],
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.all(40),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.shade200,
                        blurRadius: 20,
                        offset: Offset(0, 10),
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Text(
                    "$count",
                    style: TextStyle(
                      fontSize: 100,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade700,
                    ),
                  ),
                ),
                SizedBox(height: 60),
                Container(
                  padding: EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.purple.shade200,
                        blurRadius: 20,
                        offset: Offset(0, 10),
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            count++;
                          });
                          print("+ $count");
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green.shade400,
                          padding: EdgeInsets.symmetric(
                            horizontal: 50,
                            vertical: 18,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          elevation: 8,
                        ),
                        child: Text(
                          "+",
                          style: TextStyle(
                            fontSize: 40,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      FilledButton(
                        onPressed: () {
                          setState(() {
                            count--;
                          });
                          print("- $count");
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.red.shade400,
                          padding: EdgeInsets.symmetric(
                            horizontal: 50,
                            vertical: 18,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: Text(
                          "-",
                          style: TextStyle(
                            fontSize: 40,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      OutlinedButton(
                        onPressed: () {
                          setState(() {
                            count++;
                          });
                          print("* $count");
                        },
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(
                            color: Colors.orange.shade400,
                            width: 3,
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 50,
                            vertical: 18,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: Text(
                          "*",
                          style: TextStyle(
                            fontSize: 40,
                            color: Colors.orange.shade400,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      OutlinedButton(
                        onPressed: () {
                          setState(() {
                            count = 0;
                          });
                          print("Reset $count");
                        },
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(
                            color: Colors.purple.shade400,
                            width: 3,
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 18,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: Text(
                          "Reset",
                          style: TextStyle(
                            fontSize: 24,
                            color: Colors.purple.shade400,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            FloatingActionButton(
              onPressed: () {
                setState(() {
                  count++;
                });
              },
              backgroundColor: Colors.green.shade400,
              child: Icon(Icons.add, size: 30),
            ),
            SizedBox(width: 15),
            FloatingActionButton(
              onPressed: () {
                setState(() {
                  count--;
                });
              },
              backgroundColor: Colors.red.shade400,
              child: Icon(Icons.remove, size: 30),
            ),
            SizedBox(width: 15),
            FloatingActionButton(
              onPressed: () {
                setState(() {
                  count *= 2;
                });
              },
              backgroundColor: Colors.orange.shade400,
              child: Icon(Icons.close, size: 30),
            ),
            SizedBox(width: 15),
            FloatingActionButton(
              onPressed: () {
                setState(() {
                  count = 0;
                });
                print("Reset $count");
              },
              backgroundColor: Colors.purple.shade400,
              child: Icon(Icons.refresh, size: 30),
            ),
          ],
        ),
      ),
    );
  }
}