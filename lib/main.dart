import 'package:flutter/material.dart';
import 'second_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TextField Example',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController input1 = TextEditingController();
  TextEditingController input2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("TextField Example")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: input1,
              decoration: InputDecoration(
                labelText: "الحقل الأول",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),

            TextField(
              controller: input2,
              decoration: InputDecoration(
                labelText: "الحقل الثاني",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),

            // زر الطباعة من الحقل الأول إلى الثاني
            ElevatedButton(
              onPressed: () {
                setState(() {
                  input2.text = input1.text;
                });
              },
              child: Text("طباعة النص في الحقل الثاني"),
            ),
            SizedBox(height: 16),

            // زر الانتقال إلى صفحة ثانية مع تمرير البيانات
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SecondPage(
                      data: input1.text, // تمرير بيانات الحقل الأول
                    ),
                  ),
                );
              },
              child: Text("الذهاب لصفحة أخرى مع تمرير البيانات"),
            ),
          ],
        ),
      ),
    );
  }
}
