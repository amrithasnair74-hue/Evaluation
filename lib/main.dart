
// import 'package:evaluation/meals.dart';
// import 'package:evaluation/new.dart';
// import 'package:flutter/material.dart';

// void main(){
//   runApp(const MyWidget());
// }
// class MyWidget extends StatelessWidget {
//   const MyWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner:false,
//       home:Welcome(),
//     );
//   }
// }
// class communitygarden extends StatefulWidget {
//   const communitygarden({super.key});

//   @override
//   State<communitygarden> createState() => communitygardenState();
// }

// class communitygardenState extends State<communitygarden> {
//   @override
//   Widget build(BuildContext context) {
//     return const Placeholder();
//   }  
// }
import 'package:evaluation/meals.dart';
import 'package:evaluation/new.dart';
import 'package:evaluation/provider/provider.dart';
import 'package:evaluation/userpage.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


void main() {
  runApp(const MyWidget());
}
class MyWidget extends StatelessWidget {
  const MyWidget({super.key});
  @override
   Widget build(BuildContext context) {
    return MultiProvider(providers: [ChangeNotifierProvider(create: (_)=>ProfileProvider())],
      child: MaterialApp(debugShowCheckedModeBanner: false, home:Welcome()));
  }
}

