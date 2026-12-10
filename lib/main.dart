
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
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFFF3FAF8),
      ),
      home: const HomePage(),
    );
  }
}

const List<String> districts = [
  'आगरा', 'अलीगढ़', 'अम्बेडकर नगर', 'अमेठी', 'अमरोहा',
  'औरैया', 'अयोध्या', 'आजमगढ़', 'बागपत', 'बहराइच',
  'बलिया', 'बलरामपुर', 'बांदा', 'बाराबंकी', 'बरेली',
  'बस्ती', 'भदोही', 'बिजनौर', 'बदायूं', 'बुलंदशहर',
  'चंदौली', 'चित्रकूट', 'देवरिया', 'एटा', 'इटावा',
  'फर्रुखाबाद', 'फतेहपुर', 'फिरोजाबाद', 'गौतम बुद्ध नगर',
  'गाजियाबाद', 'गाजीपुर', 'गोंडा', 'गोरखपुर', 'हमीरपुर',
  'हापुड़', 'हरदोई', 'हाथरस', 'जालौन', 'जौनपुर',
  'झांसी', 'कन्नौज', 'कानपुर देहात', 'कानपुर नगर',
  'कासगंज', 'कौशाम्बी', 'कुशीनगर', 'लखीमपुर खीरी',
  'ललितपुर', 'लखनऊ', 'महाराजगंज', 'महोबा', 'मैनपुरी',
  'मथुरा', 'मऊ', 'मेरठ', 'मिर्जापुर', 'मुरादाबाद',
  'मुजफ्फरनगर', 'पीलीभीत', 'प्रतापगढ़', 'प्रयागराज',
  'रायबरेली', 'रामपुर', 'सहारनपुर', 'संभल',
  'संत कबीर नगर', 'शाहजहांपुर', 'शामली', 'श्रावस्ती',
  'सिद्धार्थनगर', 'सीतापुर', 'सोनभद्र', 'सुल्तानपुर',
  'उन्नाव', 'वाराणसी'
];

const List<String> services = [
  'व्यक्तिगत मदद',
  'सामान की डिलीवरी',
  'अस्पताल में सहायता',
  'बुजुर्गों की मदद',
  'बच्चों के काम',
  'खरीदारी और छोटे काम',
  'यात्रा में सहायता',
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? selectedDistrict;
  final areaController = TextEditingController();

  @override
  void dispose() {
    areaController.dispose();
    super.dispose();
  }

  void openRegistration(String role) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RegistrationPage(role: role),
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
        backgroundColor: Colors.teal.shade100,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const SizedBox(height: 12),
          const Text(
            'आपका स्वागत है!',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'जरूरत के समय मदद अब आपके अपने क्षेत्र में',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text(
                    'अपना क्षेत्र चुनें',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 14),
                  DropdownButtonFormField<String>(
                    value: selectedDistrict,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'जिला चुनें',
                      border: OutlineInputBorder(),
                    ),
                    items: districts.map((district) {
                      return DropdownMenuItem(
                        value: district,
                        child: Text(district),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() => selectedDistrict = value);
                    },
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: areaController,
                    decoration: const InputDecoration(
                      labelText: 'गांव, कस्बा या मोहल्ला लिखें',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.location_on),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () {
                        if (selectedDistrict == null ||
                            areaController.text.trim().isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('जिला और अपना क्षेत्र भरें।'),
                            ),
                          );
                          return;
                        }
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'क्षेत्र चुना गया। वास्तविक मददगार खोजने की सुविधा आगे जुड़ेगी।',
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.search),
                      label: const Text('अपने क्षेत्र में मदद खोजें'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'हमारी सेवाएं',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ...services.map(
            (service) => Card(
              child: ListTile(
                leading: const Icon(Icons.check_circle, color: Colors.teal),
                title: Text(service),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Personal Help से जुड़ें',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => openRegistration('ग्राहक'),
              icon: const Icon(Icons.person),
              label: const Text('ग्राहक रजिस्ट्रेशन'),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => openRegistration('मददगार'),
              icon: const Icon(Icons.handshake),
              label: const Text('मददगार रजिस्ट्रेशन'),
            ),
          ),
          const SizedBox(height: 24),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'शुरुआत हरदोई से। इसके बाद उत्तर प्रदेश के सभी जिलों और आगे पूरे भारत में विस्तार।',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class RegistrationPage extends StatefulWidget {
  final String role;

  const RegistrationPage({super.key, required this.role});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final mobileController = TextEditingController();
  final areaController = TextEditingController();
  final addressController = TextEditingController();

  String? district;
  String? selectedService;
  String? gender;
  bool consent = false;

  @override
  void dispose() {
    nameController.dispose();
    mobileController.dispose();
    areaController.dispose();
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isHelper = widget.role == 'मददगार';

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.role} रजिस्ट्रेशन'),
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Text(
              '${widget.role} की जानकारी भरें',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'पूरा नाम',
                border: OutlineInputBorder(),
              ),
              validator: (value) =>
                  value == null || value.trim().isEmpty
                      ? 'अपना नाम लिखें'
                      : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: mobileController,
              keyboardType: TextInputType.phone,
              maxLength: 10,
              decoration: const InputDecoration(
                labelText: 'मोबाइल नंबर',
                border: OutlineInputBorder(),
              ),
              validator: (value) =>
                  value == null || !RegExp(r'^[6-9][0-9]{9}$').hasMatch(value)
                      ? 'सही 10 अंकों का मोबाइल नंबर लिखें'
                      : null,
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: district,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'जिला चुनें',
                border: OutlineInputBorder(),
              ),
              items: districts.map((d) {
                return DropdownMenuItem(value: d, child: Text(d));
              }).toList(),
              onChanged: (value) => setState(() => district = value),
              validator: (value) => value == null ? 'जिला चुनें' : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: areaController,
              decoration: const InputDecoration(
                labelText: 'गांव, कस्बा या मोहल्ला',
                border: OutlineInputBorder(),
              ),
              validator: (value) =>
                  value == null || value.trim().isEmpty
                      ? 'अपना क्षेत्र लिखें'
                      : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: addressController,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'पूरा पता',
                border: OutlineInputBorder(),
              ),
              validator: (value) =>
                  value == null || value.trim().isEmpty
                      ? 'अपना पता लिखें'
                      : null,
            ),
            if (isHelper) ...[
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                value: gender,
                decoration: const InputDecoration(
                  labelText: 'लिंग',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 'पुरुष', child: Text('पुरुष')),
                  DropdownMenuItem(value: 'महिला', child: Text('महिला')),
                  DropdownMenuItem(value: 'अन्य', child: Text('अन्य')),
                ],
                onChanged: (value) => setState(() => gender = value),
                validator: (value) => value == null ? 'लिंग चुनें' : null,
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                value: selectedService,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'आप कौन-सी मदद दे सकते हैं?',
                  border: OutlineInputBorder(),
                ),
                items: services.map((s) {
                  return DropdownMenuItem(value: s, child: Text(s));
                }).toList(),
                onChanged: (value) =>
                    setState(() => selectedService = value),
                validator: (value) =>
                    value == null ? 'अपनी सेवा चुनें' : null,
              ),
            ],
            const SizedBox(height: 18),
            CheckboxListTile(
              value: consent,
              onChanged: (value) =>
                  setState(() => consent = value ?? false),
              controlAffinity: ListTileControlAffinity.leading,
              title: const Text(
                'मैं अपनी दी गई जानकारी के उपयोग के लिए सहमत हूं।',
              ),
              contentPadding: EdgeInsets.zero,
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  if (!formKey.currentState!.validate()) return;
                  if (!consent) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('कृपया सहमति दें।'),
                      ),
                    );
                    return;
                  }
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'फॉर्म का डिजाइन तैयार है। जानकारी सेव करने की सुविधा अभी जुड़नी बाकी है।',
                      ),
                    ),
                  );
                },
                child: const Text('रजिस्ट्रेशन जमा करें'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
