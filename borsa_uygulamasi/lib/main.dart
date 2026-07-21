import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main()
{
  runApp(BorsaUygulamam());
}

class BorsaUygulamam extends StatefulWidget {
  const BorsaUygulamam({super.key});

  @override
  State<BorsaUygulamam> createState() => _BorsaUygulamamState();
}

class _BorsaUygulamamState extends State<BorsaUygulamam> {
  String dolarDegeri = "Yükleniyor...";
String euroDegeri = "Yükleniyor...";
String sterlinDegeri = "Yükleniyor...";

@override
void initState()
{
  super.initState();
  kurlarigetir();
}

  Future<void> kurlarigetir() async
{
  Uri adresDolar = Uri.parse('http://192.168.1.106:8000/doviz/dolar');
  Uri adresEuro = Uri.parse('http://192.168.1.106:8000/doviz/euro');
  Uri adresSterlin = Uri.parse('http://192.168.1.106:8000/doviz/sterlin');
  final responseDolar = await http.get(adresDolar);
  final responseEuro = await http.get(adresEuro);
  final responseSterlin = await http.get(adresSterlin);
  var cozulenDolar = jsonDecode(responseDolar.body);
  var cozulenEuro = jsonDecode(responseEuro.body);
  var cozulenSterlin = jsonDecode(responseSterlin.body);
  setState(() {
    dolarDegeri = "Dolar: " + cozulenDolar['kur'];
    euroDegeri = "Euro: " + cozulenEuro['kur'];
    sterlinDegeri = "Sterlin: " + cozulenSterlin['kur'];
  });
}
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Borsa Uygulaması",style: TextStyle(color: Colors.black87),),
          centerTitle: true,  
        ),
      body: Column(children: [
        Text(dolarDegeri,style: TextStyle(fontSize: 24),),
        Text(euroDegeri,style: TextStyle(fontSize: 24),),
        Text(sterlinDegeri,style: TextStyle(fontSize: 24),)
      ],),
      ),
    );
  }
}