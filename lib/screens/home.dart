import 'package:flutter/material.dart';
import 'package:flutter_firebase/provider/auth_provider.dart';
import 'package:flutter_firebase/screens/welcome.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    final ap = Provider.of<AuthProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        centerTitle: true,
        title: const Text(
          'Flutter phone auth',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          IconButton(
            onPressed: () {
              ap.userSignOut().then(
                (value) => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Welcome()),
                ),
              );
            },
            icon: Icon(Icons.logout_outlined, color: Colors.white),
          ),
        ],
      ),
      body: Center(
        child: Column(
          children: [
            Container(
              width: 200,
              height: 200,
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.purple.shade50,
              ),
              child: Image.asset("assets/images/image2.png"),
            ),
            const SizedBox(height: 20),
            Text(ap.userModel.name),
            Text(ap.userModel.email),
            Text(ap.userModel.phoneNumber),
            Text(ap.userModel.bio),
            Text(
              DateFormat('MMM d, yyyy hh:mm a').format(
                DateTime.fromMillisecondsSinceEpoch(
                  int.parse(ap.userModel.createdAt),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
