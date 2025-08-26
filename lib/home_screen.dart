import 'package:flutter/material.dart';
import 'package:google_map/google_map_screen.dart';
import 'package:google_map/permission_handle.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(onPressed: () {
          determinePosition().then((bhaskar){
            Navigator.push(context, MaterialPageRoute(builder: (context) => GoogleMapScreen(lat1: bhaskar.latitude, lng2: bhaskar.longitude),));
          });
        }, child: Text("Live Location")),
      ),
    );
  }
}
