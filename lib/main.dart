import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_application/controller/app_data_provider.dart';
import 'package:provider_application/home_page.dart';

void main() { 
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AppDataProvider(),
      builder: (context, child) => MaterialApp(
      // child: MaterialApp(
      //   title: 'Flutter Demo',
      //   theme: ThemeData( colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      //   ),
        home:HomePage()
      ),
    );
  }
}
