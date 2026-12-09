
import 'package:flutter/material.dart';

void main() {
  runApp(const PersonalHelpApp());
}

class PersonalHelpApp extends StatelessWidget {
  const PersonalHelpApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Personal Help',
      theme: ThemeData(
        colorSchemeSeed: Colors.teal,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personal Help'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'आपकी जरूरत, आपका मददगार।',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text('शहर हो या गाँव, मदद अब आपके पास।'),
          const SizedBox(height: 25),
          FilledButton(
            onPressed: () {},
            child: const Text('मदद बुक करें'),
          ),
          const SizedBox(height: 20),
          const Text(
            'हमारी सेवाएँ',
            style: TextStyle(fontSize: 20),
          ),
          const ListTile(
            leading: Icon(Icons.person),
            title: Text('व्यक्तिगत मदद'),
          ),
          const ListTile(
            leading: Icon(Icons.delivery_dining),
            title: Text('सामान की डिलीवरी'),
          ),
          const ListTile(
            leading: Icon(Icons.local_hospital),
            title: Text('अस्पताल में सहायता'),
          ),
          const ListTile(
            leading: Icon(Icons.elderly),
            title: Text('बुजुर्गों की मदद'),
          ),
          const ListTile(
            leading: Icon(Icons.shopping_bag),
            title: Text('खरीदारी और छोटे काम'),
          ),
        ],
      ),
    );
  }
}
