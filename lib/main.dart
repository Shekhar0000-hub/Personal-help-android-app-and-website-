import 'firebase_service.dart';
import 'package:flutter/material.dart';

void main() => runApp(const PersonalHelpApp());

const districts = [
  'हरदोई','लखनऊ','शाहजहांपुर','सीतापुर','लखीमपुर खीरी',
  'कानपुर नगर','कानपुर देहात','बरेली','उन्नाव','रायबरेली',
  'फर्रुखाबाद','कन्नौज','आगरा','अलीगढ़','अयोध्या','आजमगढ़',
  'प्रयागराज','वाराणसी','गोरखपुर','मेरठ','गाजियाबाद','नोएडा',
  'मुरादाबाद','सुल्तानपुर','जौनपुर','अन्य जिला'
];

class Service {
  final String name;
  final IconData icon;
  const Service(this.name, this.icon);
}

const services = [
  Service('व्यक्तिगत सहायता', Icons.volunteer_activism),
  Service('अस्पताल में सहायता', Icons.local_hospital),
  Service('बुजुर्गों की देखभाल', Icons.elderly),
  Service('बच्चों के काम', Icons.child_care),
  Service('सामान की डिलीवरी', Icons.delivery_dining),
  Service('खाना और टिफिन डिलीवरी', Icons.restaurant),
  Service('दवा और राशन लाना', Icons.shopping_bag),
  Service('ड्राइवर सेवा', Icons.drive_eta),
  Service('बाइक और वाहन सेवा', Icons.two_wheeler),
  Service('इलेक्ट्रिशियन', Icons.electrical_services),
  Service('प्लंबर', Icons.plumbing),
  Service('AC और कूलर मरम्मत', Icons.ac_unit),
  Service('फ्रिज और वॉशिंग मशीन', Icons.kitchen),
  Service('मोबाइल और कंप्यूटर', Icons.computer),
  Service('घरेलू काम', Icons.home),
  Service('सफाई सेवा', Icons.cleaning_services),
  Service('खाना बनाने का काम', Icons.soup_kitchen),
  Service('मजदूरी और निर्माण', Icons.construction),
  Service('लोडिंग और अनलोडिंग', Icons.inventory),
  Service('खेती और कृषि', Icons.agriculture),
  Service('पशुपालन और डेयरी', Icons.pets),
  Service('दुकान और ऑफिस कर्मचारी', Icons.store),
  Service('गोदाम और फैक्ट्री काम', Icons.factory),
  Service('यात्रा और सामान सहायता', Icons.luggage),
  Service('शादी और कार्यक्रम', Icons.celebration),
  Service('ब्यूटी और पर्सनल केयर', Icons.face),
  Service('शिक्षा और ट्यूशन', Icons.school),
  Service('सरकारी फॉर्म सहायता', Icons.description),
  Service('दस्तावेज और ऑनलाइन काम', Icons.language),
  Service('बिजनेस और प्रोफेशनल सेवा', Icons.business_center),
  Service('पेंटिंग और वेल्डिंग', Icons.format_paint),
  Service('बढ़ई और फर्नीचर', Icons.chair),
  Service('गार्ड और सुरक्षा सेवा', Icons.security),
  Service('ड्राइवर और डिलीवरी नौकरी', Icons.work),
  Service('अन्य जरूरत - खुद लिखें', Icons.add_circle),
];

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
        scaffoldBackgroundColor: const Color(0xFFF3F8F7),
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
  String? district = 'हरदोई';
  final area = TextEditingController();
  final search = TextEditingController();
  bool english = false;

  String t(String hi, String en) => english ? en : hi;

  @override
  void dispose() {
    area.dispose();
    search.dispose();
    super.dispose();
  }

  void openNeed({Service? service, bool job = false}) {
    Navigator.push(context, MaterialPageRoute(
      builder: (_) => NeedPage(
        service: service,
        district: district ?? '',
        area: area.text,
        job: job,
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final filtered = services.where((s) =>
      s.name.toLowerCase().contains(search.text.toLowerCase())).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Personal Help',
          style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.language),
            tooltip: 'Language',
            onPressed: () => setState(() => english = !english),
          ),
          IconButton(
            icon: const Icon(Icons.account_circle),
            onPressed: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => const RegistrationPage())),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: Colors.teal.shade700,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(children: [
              const Icon(Icons.handshake, size: 48, color: Colors.white),
              const SizedBox(height: 8),
              Text(t('हर जरूरत में आपकी मदद',
                'Help for every need'),
                style: const TextStyle(
                  color: Colors.white, fontSize: 25,
                  fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(t('काम करवाएँ या काम पाकर कमाएँ',
                'Get help or find work'),
                style: const TextStyle(color: Colors.white)),
            ]),
          ),
          const SizedBox(height: 18),
          Card(child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(children: [
              Text(t('अपना क्षेत्र चुनें','Choose your location'),
                style: const TextStyle(fontSize: 18,
                  fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: district,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: t('जिला','District'),
                  border: const OutlineInputBorder()),
                items: districts.map((d) =>
                  DropdownMenuItem(value: d, child: Text(d))).toList(),
                onChanged: (v) => setState(() => district = v),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: area,
                decoration: InputDecoration(
                  labelText: t('गाँव / कस्बा / मोहल्ला',
                    'Village / Town / Locality'),
                  prefixIcon: const Icon(Icons.location_on),
                  border: const OutlineInputBorder()),
              ),
            ]),
          )),
          const SizedBox(height: 18),
          Text(t('आप क्या करना चाहते हैं?',
            'What do you want to do?'),
            style: const TextStyle(fontSize: 20,
              fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(child: FilledButton.icon(
              onPressed: () => openNeed(),
              icon: const Icon(Icons.person_search),
              label: Text(t('मदद चाहिए','Get Help')),
            )),
            const SizedBox(width: 10),
            Expanded(child: OutlinedButton.icon(
              onPressed: () => Navigator.push(context,
                MaterialPageRoute(
                  builder: (_) => const RegistrationPage())),
              icon: const Icon(Icons.work),
              label: Text(t('काम चाहिए','Find Work')),
            )),
          ]),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => openNeed(job: true),
            icon: const Icon(Icons.post_add),
            label: Text(t('नौकरी / काम पोस्ट करें',
              'Post a Job / Work')),
          ),
          const SizedBox(height: 22),
          Text(t('सभी सेवाएँ','All Services'),
            style: const TextStyle(fontSize: 20,
              fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          TextField(
            controller: search,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: t('सेवा खोजें...','Search services...'),
              prefixIcon: const Icon(Icons.search),
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filtered.length,
            gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1.15,
              ),
            itemBuilder: (context, index) {
              final item = filtered[index];
              return Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => openNeed(service: item),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(item.icon, size: 34,
                          color: Colors.teal),
                        const SizedBox(height: 8),
                        Text(item.name,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 18),
          const Text(
            'Personal Help - शुरुआत हरदोई से, आगे पूरे भारत में।',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.black54),
          ),
        ],
      ),
    );
  }
}

class NeedPage extends StatefulWidget {
  final Service? service;
  final String district;
  final String area;
  final bool job;

  const NeedPage({
    super.key,
    this.service,
    required this.district,
    required this.area,
    this.job = false,
  });

  @override
  State<NeedPage> createState() => _NeedPageState();
}

class _NeedPageState extends State<NeedPage> {
  final details = TextEditingController();
  final date = TextEditingController();
  final duration = TextEditingController();
  final budget = TextEditingController();
  final overtime = TextEditingController();
  String? preference;
  String jobType = 'दैनिक';

  @override
  void dispose() {
    details.dispose();
    date.dispose();
    duration.dispose();
    budget.dispose();
    overtime.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.job ? 'काम / नौकरी पोस्ट करें' :
      (widget.service?.name ?? 'अपनी जरूरत लिखें');

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('क्षेत्र: ${widget.district} ${widget.area}',
            style: const TextStyle(color: Colors.black54)),
          const SizedBox(height: 14),
          TextField(
            controller: details,
            minLines: 4,
            maxLines: 6,
            decoration: const InputDecoration(
              labelText: 'काम या जरूरत का पूरा विवरण',
              hintText: 'क्या काम है, कहाँ करना है और क्या सहायता चाहिए?',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          if (widget.job)
            DropdownButtonFormField<String>(
              value: jobType,
              decoration: const InputDecoration(
                labelText: 'काम का प्रकार',
                border: OutlineInputBorder()),
              items: ['दैनिक','पार्ट-टाइम','फुल-टाइम',
                'महीने का','स्थायी'].map((v) =>
                DropdownMenuItem(value: v, child: Text(v))).toList(),
              onChanged: (v) => setState(() => jobType = v!),
            ),
          if (!widget.job) ...[
            TextField(
              controller: date,
              decoration: const InputDecoration(
                labelText: 'काम की तारीख और समय',
                hintText: 'जैसे 15 दिसंबर, सुबह 10 बजे',
                border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: duration,
              decoration: const InputDecoration(
                labelText: 'कितने घंटे के लिए मदद चाहिए?',
                border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: overtime,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'अतिरिक्त समय का शुल्क (₹ प्रति घंटा)',
                border: OutlineInputBorder()),
            ),
          ],
          const SizedBox(height: 12),
          TextField(
            controller: budget,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'बजट / भुगतान (₹)',
              border: OutlineInputBorder()),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: preference,
            decoration: const InputDecoration(
              labelText: 'मददगार की पसंद',
              border: OutlineInputBorder()),
            items: ['कोई भी','महिला मददगार','पुरुष मददगार']
              .map((v) => DropdownMenuItem(
                value: v, child: Text(v))).toList(),
            onChanged: (v) => setState(() => preference = v),
          ),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: () {
              if (details.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('कृपया काम का विवरण लिखें।')));
                return;
              }
              Navigator.push(context, MaterialPageRoute(
                builder: (_) => const RegistrationPage()));
            },
            child: const Text('आगे बढ़ें और रजिस्ट्रेशन करें'),
          ),
          const SizedBox(height: 12),
          const Text(
            'नोट: यह फॉर्म अभी नमूना है। जानकारी सर्वर पर सेव नहीं होती। '
            'ऑनलाइन बुकिंग और भुगतान जोड़ना अगला चरण है।',
            style: TextStyle(fontSize: 12, color: Colors.black54)),
        ],
      ),
    );
  }
}

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final formKey = GlobalKey<FormState>();
  final name = TextEditingController();
  final mobile = TextEditingController();
  final locality = TextEditingController();
  String? district;
  bool customer = true;
  bool helper = false;
  bool consent = false;

  @override
  void dispose() {
    name.dispose();
    mobile.dispose();
    locality.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('रजिस्ट्रेशन')),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text('एक अकाउंट से दोनों काम कर सकते हैं',
              style: TextStyle(fontSize: 20,
                fontWeight: FontWeight.bold)),
            const SizedBox(height: 14),
            TextFormField(
              controller: name,
              decoration: const InputDecoration(
                labelText: 'पूरा नाम',
                border: OutlineInputBorder()),
              validator: (v) =>
                v == null || v.trim().isEmpty ? 'नाम लिखें' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: mobile,
              keyboardType: TextInputType.phone,
              maxLength: 10,
              decoration: const InputDecoration(
                labelText: 'मोबाइल नंबर',
                border: OutlineInputBorder()),
              validator: (v) =>
                v == null ||
                !RegExp(r'^[6-9][0-9]{9}$').hasMatch(v)
                  ? 'सही 10 अंकों का नंबर लिखें' : null,
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: district,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'जिला चुनें',
                border: OutlineInputBorder()),
              items: districts.map((d) =>
                DropdownMenuItem(value: d, child: Text(d))).toList(),
              onChanged: (v) => setState(() => district = v),
              validator: (v) => v == null ? 'जिला चुनें' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: locality,
              decoration: const InputDecoration(
                labelText: 'गाँव / कस्बा / मोहल्ला',
                border: OutlineInputBorder()),
              validator: (v) =>
                v == null || v.trim().isEmpty
                  ? 'अपना क्षेत्र लिखें' : null,
            ),
            const SizedBox(height: 14),
            CheckboxListTile(
              value: customer,
              onChanged: (v) =>
                setState(() => customer = v ?? false),
              title: const Text('मुझे काम करवाना है - ग्राहक'),
            ),
            CheckboxListTile(
              value: helper,
              onChanged: (v) =>
                setState(() => helper = v ?? false),
              title: const Text('मुझे काम करना है - मददगार'),
            ),
            CheckboxListTile(
              value: consent,
              onChanged: (v) =>
                setState(() => consent = v ?? false),
              title: const Text('मैं अपनी जानकारी देने की सहमति देता/देती हूँ'),
            ),
            const SizedBox(height: 16),
            
FilledButton(
  onPressed: () async {
    if (!formKey.currentState!.validate()) return;

    if (!customer && !helper) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('कम से कम एक भूमिका चुनें।'),
        ),
      );
      return;
    }

    if (!consent) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('कृपया सहमति दें।'),
        ),
      );
      return;
    }

    try {
      await FirebaseService.saveProfile(
        name: name.text.trim(),
        mobile: mobile.text.trim(),
        district: district ?? '',
        locality: locality.text.trim(),
        customer: customer,
        helper: helper,
      );

      if (!mounted) return;

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('रजिस्ट्रेशन सफल'),
          content: const Text(
            'आपकी जानकारी Firebase में सेव हो गई है।',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text('ठीक है'),
            ),
          ],
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('जानकारी सेव नहीं हुई: $e'),
        ),
      );
    }
  },
  child: const Text('रजिस्ट्रेशन फॉर्म जाँचें'),
),

            const SizedBox(height: 12),
            const Text(
              'सुरक्षा: अभी आधार नंबर, बैंक विवरण, OTP या पूरा घर का पता न भरें।',
              style: TextStyle(fontSize: 12, color: Colors.black54)),
          ],
        ),
      ),
    );
  }
}
