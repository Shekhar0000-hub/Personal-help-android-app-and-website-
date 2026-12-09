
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

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> districts = [
    'हरदोई',
    'लखनऊ',
    'शाहजहांपुर',
    'बरेली',
    'कानपुर नगर',
    'अन्य जिला',
  ];

  String selectedDistrict = 'हरदोई';

  final otherDistrictController = TextEditingController();
  final areaController = TextEditingController();

  String get districtName {
    if (selectedDistrict == 'अन्य जिला') {
      return otherDistrictController.text.trim();
    }
    return selectedDistrict;
  }

  @override
  void dispose() {
    otherDistrictController.dispose();
    areaController.dispose();
    super.dispose();
  }

  void showBookingMessage() {
    if (districtName.isEmpty || areaController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('जिला और अपना क्षेत्र भरें।'),
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('आपकी लोकेशन'),
        content: Text(
          'जिला: $districtName\n'
          'क्षेत्र: ${areaController.text}\n\n'
          'इस क्षेत्र के लिए बुकिंग सुविधा तैयार की जा रही है।',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ठीक है'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Personal Help',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'आपकी जरूरत, आपका मददगार।',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'शहर हो या गाँव, मदद अब आपके पास।',
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 25),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'अपना जिला और क्षेत्र चुनें',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),

                  const Text('जिला चुनें'),
                  const SizedBox(height: 8),

                  DropdownButtonFormField<String>(
                    value: selectedDistrict,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.location_city),
                    ),
                    items: districts.map((district) {
                      return DropdownMenuItem(
                        value: district,
                        child: Text(district),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          selectedDistrict = value;
                        });
                      }
                    },
                  ),

                  if (selectedDistrict == 'अन्य जिला') ...[
                    const SizedBox(height: 15),
                    TextField(
                      controller: otherDistrictController,
                      decoration: const InputDecoration(
                        labelText: 'जिले का नाम लिखें',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],

                  const SizedBox(height: 16),
                  const Text('शहर, मोहल्ला या गाँव'),
                  const SizedBox(height: 8),

                  TextField(
                    controller: areaController,
                    decoration: const InputDecoration(
                      hintText: 'अपना क्षेत्र लिखें',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.place),
                    ),
                  ),

                  const SizedBox(height: 18),

                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: showBookingMessage,
                      icon: const Icon(Icons.search),
                      label: const Text('अपने क्षेत्र में मदद खोजें'),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'हमारी सेवाएँ',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),

          const ListTile(
            leading: Icon(Icons.person, color: Colors.teal),
            title: Text('व्यक्तिगत मदद'),
          ),
          const ListTile(
            leading: Icon(Icons.delivery_dining, color: Colors.teal),
            title: Text('सामान की डिलीवरी'),
          ),
          const ListTile(
            leading: Icon(Icons.local_hospital, color: Colors.teal),
            title: Text('अस्पताल में सहायता'),
          ),
          const ListTile(
            leading: Icon(Icons.elderly, color: Colors.teal),
            title: Text('बुजुर्गों की मदद'),
          ),
          const ListTile(
            leading: Icon(Icons.shopping_bag, color: Colors.teal),
            title: Text('खरीदारी और छोटे काम'),
          ),

          const SizedBox(height: 15),

          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Personal Help\n'
                'शुरुआत हरदोई से। '
                'इसके बाद लखनऊ, शाहजहांपुर, '
                'बरेली, कानपुर और अन्य जिलों में विस्तार।',
                style: TextStyle(fontSize: 15),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
