import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Future<void> showDialog1() {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Basic dialog title'),
          content: const Text(
            'A dialog is a type of modal window that\n'
            'appears in front of app content to\n'
            'provide critical information, or prompt\n'
            'for a decision to be made.',
          ),
        );
      },
    );
  }

  final firebaseauth = FirebaseAuth.instance;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      drawer: Drawer(width: 230),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 119, 116, 116),
        title: Center(
          child: Text("GenInterview", style: TextStyle(color: Colors.black)),
        ),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: .start,
          children: [
            SizedBox(height: 10),
            Text("HI... ", style: TextStyle(color: Colors.white)),
            Align(
              alignment: Alignment.bottomCenter,
              child: Text(
                "${firebaseauth.currentUser?.email}",
                style: TextStyle(color: Colors.white),
              ),
            ),
            SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: () => showDialog1(),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Center(child: Text("Start an AI interview")),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Spacer(),
            GestureDetector(
              onTap: () async {
                await firebaseauth.signOut();
              },
              child: Text(
                "Logout!",
                style: TextStyle(
                  decoration: TextDecoration.underline,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
