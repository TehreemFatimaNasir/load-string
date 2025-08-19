import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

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
      home:const  Surahwaqia(),
    );
  }
}

class Surahwaqia extends StatefulWidget {
  const Surahwaqia({super.key});

  @override
  State<Surahwaqia> createState() => _SurahwaqiaState();
}

class _SurahwaqiaState extends State<Surahwaqia> {
  List list = [];
  Map surahmap = {};

  load() async {
    final response = await rootBundle.loadString('assets/surahwaqia.json');
    setState(() {
      surahmap = jsonDecode(response);
      list = surahmap["data"]["ayahs"];
    });
  }

  @override
  void initState() {
    super.initState();
    load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color(0xFF00ACC1), 
        title: Text(
          "سورة الواقعة",
          style: GoogleFonts.scheherazadeNew(
            fontSize: 28,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: list.length,
        itemBuilder: (context, index) {
          return Container(
            color: Colors.cyan.shade200,
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            child: Text(
              list[index]["text"],
              textDirection: TextDirection.rtl,
              style: GoogleFonts.scheherazadeNew(
                color: Colors.black,
                fontSize: 24,
                height: 1.6,
              ),
            ),
          );
        },
      ),
    );
  }
}
