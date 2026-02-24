import 'package:flutter/material.dart';
import 'package:metaposkds/provide/HoldAndReleaseItemProvider.dart';
import 'package:provider/provider.dart';
import 'provide/RemoveRestoreItemProvider.dart';
import 'DashBoardScreen/Home/homePage.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => RemoveRestoreItemProvider()),
        ChangeNotifierProvider(create: (_) => HoldAndReleaseItemProvider(),),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KDS',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: HomePageScreen(),
    );
  }
}

// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MultiProvider(
//       providers: appProviders,
//       child: MaterialApp(
//         debugShowCheckedModeBanner: false,
//         title: 'KDS',
//         theme: ThemeData(
//           colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//           useMaterial3: true,
//         ),
//         home:  HomePageScreen(),
//       ),
//     );
//   }
// }