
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
      appBar: AppBar(title: const Text('Personal Help')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'आपकी जरूरत, आपका मददगार।',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text('शहर हो या गाँव, मदद अब आपके पास।'),
          const SizedBox(height: 25),
          FilledButton(
            onPressed: () {},
            child: const Text('मदद बुक करें'),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            icon: const Icon(Icons.person_add),
            label: const Text('Helper बनें - रजिस्ट्रेशन करें'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const HelperRegistrationPage(),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          const Text('हमारी सेवाएँ', style: TextStyle(fontSize: 20)),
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

class HelperRegistrationPage extends StatefulWidget {
  const HelperRegistrationPage({super.key});

  @override
  State<HelperRegistrationPage> createState() =>
      _HelperRegistrationPageState();
}

class _HelperRegistrationPageState
    extends State<HelperRegistrationPage> {
  final nameController = TextEditingController();
  final mobileController = TextEditingController();
  final districtController = TextEditingController();
  final addressController = TextEditingController();

  String service = 'व्यक्तिगत मदद';
  bool consent = false;

  @override
  void dispose() {
    nameController.dispose();
    mobileController.dispose();
    districtController.dispose();
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Helper Registration')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Helper बनें',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          const Text('अपनी जानकारी भरकर रजिस्ट्रेशन शुरू करें।'),
          const SizedBox(height: 20),
          TextField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: 'पूरा नाम',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: mobileController,
            keyboardType: TextInputType.phone,
            maxLength: 10,
            decoration: const InputDecoration(
              labelText: 'मोबाइल नंबर',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: districtController,
            decoration: const InputDecoration(
              labelText: 'जिला',
              hintText: 'जैसे हरदोई',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: addressController,
            decoration: const InputDecoration(
              labelText: 'गाँव / मोहल्ला / पता',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 15),
          const Text('आप कौन सी सेवा देंगे?'),
          DropdownButtonFormField<String>(
            value: service,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
            ),
            items: [
              'व्यक्तिगत मदद',
              'डिलीवरी',
              'अस्पताल में सहायता',
              'बुजुर्गों की मदद',
              'खरीदारी और छोटे काम',
            ].map((item) {
              return DropdownMenuItem(
                value: item,
                child: Text(item),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() => service = value);
              }
            },
          ),
          const SizedBox(height: 20),
          const Text(
            'पहचान सत्यापन',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
          const Text(
            'आधार सत्यापन अधिकृत और सुरक्षित व्यवस्था से किया जाएगा। '
            'अभी इस फॉर्म में आधार नंबर या आधार फोटो न भरें।',
          ),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            value: consent,
            onChanged: (value) {
              setState(() => consent = value ?? false);
            },
            title: const Text(
              'मैं अपनी जानकारी के उपयोग और सत्यापन के लिए सहमति देता/देती हूँ।',
            ),
          ),
          const SizedBox(height: 15),
          FilledButton(
            onPressed: () {
              if (nameController.text.trim().isEmpty ||
                  mobileController.text.trim().length != 10 ||
                  districtController.text.trim().isEmpty ||
                  addressController.text.trim().isEmpty ||
                  !consent) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('सभी जानकारी और सहमति जरूरी है।'),
                  ),
                );
                return;
              }

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'फॉर्म तैयार है। सर्वर जुड़ने के बाद रजिस्ट्रेशन सेव होगा।',
                  ),
                ),
              );
            },
            child: const Text('रजिस्ट्रेशन जमा करें'),
          ),
        ],
      ),
    );
  }
}
