import 'package:flutter/material.dart';
import 'firebase_service.dart';

void main() => runApp(const PersonalHelpApp());
const Color brand = Color(0xFF172B4D);
const Color ink = Color(0xFF172B4D);
const Color canvas = Color(0xFFF7F3E9);
bool profileRegistered = false;

const List<String> districts = [
  'हरदोई','लखनऊ','शाहजहांपुर','सीतापुर','लखीमपुर खीरी','कानपुर नगर',
  'कानपुर देहात','बरेली','उन्नाव','रायबरेली','फर्रुखाबाद','कन्नौज',
  'आगरा','अलीगढ़','अयोध्या','आजमगढ़','प्रयागराज','वाराणसी','गोरखपुर',
  'मेरठ','गाजियाबाद','नोएडा','मुरादाबाद','सुल्तानपुर','जौनपुर','अन्य जिला'
];

class ServiceItem {
  final String name;
  final IconData icon;
  final String description;
  const ServiceItem(this.name, this.icon, this.description);
}

const List<ServiceItem> serviceItems = [
  ServiceItem('अस्पताल सहायता', Icons.local_hospital_outlined, 'मरीज की देखभाल और अस्पताल के काम'),
  ServiceItem('बुजुर्गों की मदद', Icons.elderly_outlined, 'दैनिक जरूरतों में सहयोग'),
  ServiceItem('सामान डिलीवरी', Icons.delivery_dining, 'घर या दुकान तक सामान पहुँचाना'),
  ServiceItem('खरीदारी व घरेलू काम', Icons.shopping_bag_outlined, 'बाजार और रोजमर्रा के काम'),
  ServiceItem('ड्राइवर सेवा', Icons.directions_car_outlined, 'जरूरत के अनुसार ड्राइवर'),
  ServiceItem('बच्चों के काम', Icons.child_care_outlined, 'पिकअप, ड्रॉप और अन्य सहायता'),
  ServiceItem('इलेक्ट्रिशियन', Icons.electrical_services_outlined, 'बिजली और वायरिंग का काम'),
  ServiceItem('प्लंबर', Icons.plumbing_outlined, 'पानी की लाइन और फिटिंग'),
  ServiceItem('AC / कूलर मरम्मत', Icons.ac_unit_outlined, 'कूलिंग उपकरणों की सर्विस'),
  ServiceItem('घर की सफाई', Icons.cleaning_services_outlined, 'सफाई और व्यवस्थित करने में मदद'),
  ServiceItem('खाना / टिफिन', Icons.restaurant_outlined, 'खाना पहुँचाना और टिफिन सेवा'),
  ServiceItem('मजदूरी / लोडिंग', Icons.construction_outlined, 'मजदूरी, शिफ्टिंग और लोडिंग'),
  ServiceItem('खेती के काम', Icons.agriculture_outlined, 'खेत और कृषि संबंधी सहायता'),
  ServiceItem('वाहन संबंधी काम', Icons.two_wheeler_outlined, 'वाहन की छोटी-मोटी जरूरतें'),
  ServiceItem('दुकान / ऑफिस काम', Icons.storefront_outlined, 'दुकान और कार्यालय में सहयोग'),
  ServiceItem('मोबाइल / कंप्यूटर', Icons.devices_outlined, 'तकनीकी सहायता और सेटअप'),
  ServiceItem('बढ़ई / पेंटर', Icons.handyman_outlined, 'लकड़ी, पेंट और मरम्मत'),
  ServiceItem('यात्रा सहायता', Icons.luggage_outlined, 'यात्रा और सामान में मदद'),
  ServiceItem('अन्य जरूरत', Icons.more_horiz, 'अपनी जरूरत लिखकर बताएँ'),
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
        scaffoldBackgroundColor: canvas,
        colorScheme: ColorScheme.fromSeed(seedColor: brand, primary: brand),
        fontFamily: 'Roboto',
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFFD8D1C2))),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: brand, width: 1.5)),
        ),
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
  String district = 'हरदोई';
  String search = '';
  final areaController = TextEditingController();
  final searchController = TextEditingController();

  @override
  void dispose() {
    areaController.dispose();
    searchController.dispose();
    super.dispose();
  }

  void openRegistration({String? service, bool helper = false}) {
    Navigator.push(context, MaterialPageRoute(
      builder: (_) => RegistrationPage(
        district: district,
        locality: areaController.text.trim(),
        initialHelper: helper,
        service: service,
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final searchAliases = {
  'ड्राइवर सेवा': 'driver driving car चालक',
  'अस्पताल सहायता': 'hospital patient',
  'बुजुर्गों की मदद': 'elderly old age',
  'सामान डिलीवरी': 'delivery parcel',
  'खरीदारी व घरेलू काम': 'shopping home',
  'इलेक्ट्रिशियन': 'electrician electrical',
  'प्लंबर': 'plumber plumbing',
  'घर की सफाई': 'cleaning',
  'खाना / टिफिन': 'food tiffin',
  'खेती के काम': 'farming agriculture',
};

final filtered = serviceItems.where((s) {
  final keywords = searchAliases[s.name] ?? '';
  final searchable = '${s.name} ${s.description} $keywords'.toLowerCase();
  return searchable.contains(search.trim().toLowerCase());
}).toList();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: canvas,
        surfaceTintColor: Colors.transparent,
        titleSpacing: 18,
        title: Row(children: [
          Container(
            height: 38, width: 38,
            decoration: BoxDecoration(color: brand, borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.handshake_rounded, color: Colors.white),
          ),
          const SizedBox(width: 10),
          const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Personal Help', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: ink)),
            Text('आपकी मदद, आपके अपने शहर में', style: TextStyle(fontSize: 10, color: Colors.black54)),
          ]),
        ]),
        actions: [
          IconButton(
            tooltip: 'रजिस्ट्रेशन',
            onPressed: () => openRegistration(),
            icon: const Icon(Icons.account_circle_outlined, color: ink, size: 27),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF172B4D), Color(0xFF344F78)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(26),
                boxShadow: [BoxShadow(color: brand.withOpacity(.18), blurRadius: 20, offset: const Offset(0, 9))],
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(.16), borderRadius: BorderRadius.circular(30)),
                  child: const Text('HELP WHEN YOU NEED IT', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1)),
                ),
                const SizedBox(height: 15),
                const Text('हर जरूरत में\nआपके साथ मददगार', style: TextStyle(color: Colors.white, fontSize: 27, height: 1.2, fontWeight: FontWeight.w800)),
                const SizedBox(height: 9),
                Text('घर, अस्पताल, बाजार या काम की जगह — अपनी जरूरत के अनुसार मदद पाएँ।',
                  style: TextStyle(color: Colors.white.withOpacity(.9), fontSize: 13, height: 1.5)),
                const SizedBox(height: 18),
                Row(children: [
                  Expanded(child: _HeroButton(label: 'मुझे मदद चाहिए', icon: Icons.search, onTap: () => openRegistration())),
                  const SizedBox(width: 10),
                  Expanded(child: _HeroButton(label: 'मुझे काम चाहिए', icon: Icons.work_outline, onTap: () => openRegistration(helper: true), outlined: true)),
                ]),
              ]),
            ),
            const SizedBox(height: 22),
            const _SectionHeading(title: 'अपना क्षेत्र चुनें', subtitle: 'आपके आसपास उपलब्ध मदद देखने के लिए'),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: district,
                  isExpanded: true,
                  decoration: const InputDecoration(prefixIcon: Icon(Icons.location_city_outlined), labelText: 'जिला'),
                  items: districts.map((d) => DropdownMenuItem(value: d, child: Text(d, overflow: TextOverflow.ellipsis))).toList(),
                  onChanged: (v) => setState(() => district = v ?? district),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(child: TextField(controller: areaController, decoration: const InputDecoration(prefixIcon: Icon(Icons.place_outlined), labelText: 'मोहल्ला / गाँव'))),
            ]),
            const SizedBox(height: 24),
            const _SectionHeading(title: 'किस काम के लिए मदद चाहिए?', subtitle: 'सेवा चुनें और अपनी जरूरत बताएँ'),
            const SizedBox(height: 12),
            TextField(
              controller: searchController,
              onChanged: (v) => setState(() => search = v),
              decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'सेवा खोजें जैसे ड्राइवर, अस्पताल...'),
            ),
            const SizedBox(height: 14),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filtered.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: .88),
              itemBuilder: (context, index) {
                final item = filtered[index];
                return InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => Navigator.push(context, MaterialPageRoute(
                    builder: (_) => NeedPage(service: item.name, district: district, locality: areaController.text.trim()),
                  )),
                  child: Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE8EEEE))),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Container(height: 43, width: 43, decoration: BoxDecoration(color: const Color(0xFFE8F5F3), borderRadius: BorderRadius.circular(14)), child: Icon(item.icon, color: brand, size: 23)),
                      const SizedBox(height: 9),
                      Text(item.name, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: ink)),
                    ]),
                  ),
                );
              },
            ),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(color: const Color(0xFFF0E9D9) , borderRadius: BorderRadius.circular(20)),
              child: const Row(children: [
                Icon(Icons.verified_user_outlined, color: brand, size: 28),
                SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('सुरक्षा और भरोसा', style: TextStyle(fontWeight: FontWeight.w800, color: ink)),
                  SizedBox(height: 3),
                  Text('आपकी निजी जानकारी सार्वजनिक रूप से नहीं दिखाई जानी चाहिए।', style: TextStyle(fontSize: 12, color: Colors.black54, height: 1.4)),
                ])),
              ]),
            ),
            const SizedBox(height: 18),
            const Center(child: Text('शुरुआत हरदोई से, सेवा क्षेत्र पूरे उत्तर प्रदेश तक', textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: Colors.black45))),
          ],
        ),
      ),
    );
  }
}

class _HeroButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final bool outlined;
  const _HeroButton({required this.label, required this.icon, required this.onTap, this.outlined = false});
  @override
  Widget build(BuildContext context) => OutlinedButton.icon(
    onPressed: onTap,
    icon: Icon(icon, size: 17),
    label: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
    style: OutlinedButton.styleFrom(
      foregroundColor: outlined ? Colors.white : brand,
      backgroundColor: outlined ? Colors.white.withOpacity(.12) : Colors.white,
      side: BorderSide(color: outlined ? Colors.white.withOpacity(.55) : Colors.white),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
  );
}

class _SectionHeading extends StatelessWidget {
  final String title;
  final String subtitle;
  const _SectionHeading({required this.title, required this.subtitle});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: ink)),
    const SizedBox(height: 3),
    Text(subtitle, style: const TextStyle(fontSize: 11, color: Colors.black54)),
  ]);
}

class NeedPage extends StatefulWidget {
  final String service;
  final String district;
  final String locality;
  const NeedPage({super.key, required this.service, required this.district, required this.locality});
  @override
  State<NeedPage> createState() => _NeedPageState();
}

class _NeedPageState extends State<NeedPage> {
  final details = TextEditingController();
  final dateTime = TextEditingController();
  final duration = TextEditingController();
  final budget = TextEditingController();
  final area = TextEditingController();
  String preference = 'कोई भी मददगार';
  @override
  void initState() {
    super.initState();
    area.text = widget.locality;
  }
  @override
  
@override
void dispose() {
  details.dispose();
  dateTime.dispose();
  duration.dispose();
  budget.dispose();
  area.dispose();
  super.dispose();
}

@override
Widget build(BuildContext context) => Scaffold(
  appBar: AppBar(
    title: const Text('अपनी जरूरत बताएँ'),
    backgroundColor: canvas,
  ),
  body: ListView(
    padding: const EdgeInsets.all(18),
    children: [
      Text(
        widget.service,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w800,
          color: ink,
        ),
      ),
      const SizedBox(height: 5),
      Text(
        '${widget.district} में मदद की रिक्वेस्ट तैयार करें',
        style: const TextStyle(color: Colors.black54),
      ),
      const SizedBox(height: 20),
      TextField(
        controller: details,
        maxLines: 4,
        decoration: const InputDecoration(
          labelText: 'काम का पूरा विवरण *',
          hintText: 'आपको किस तरह की मदद चाहिए?',
        ),
      ),
      const SizedBox(height: 12),
      TextField(
        controller: area,
        decoration: const InputDecoration(labelText: 'मोहल्ला / गाँव'),
      ),
      const SizedBox(height: 12),
      TextField(
        controller: dateTime,
        decoration: const InputDecoration(labelText: 'कब मदद चाहिए?'),
      ),
      const SizedBox(height: 12),
      TextField(
        controller: duration,
        decoration: const InputDecoration(labelText: 'कितने समय के लिए?'),
      ),
      const SizedBox(height: 12),
      TextField(
        controller: budget,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(
          labelText: 'आपका अनुमानित बजट (₹)',
        ),
      ),
      const SizedBox(height: 12),
      DropdownButtonFormField<String>(
        value: preference,

        decoration: const InputDecoration(labelText: 'मददगार की पसंद'),
        items: const ['कोई भी मददगार','महिला मददगार','पुरुष मददगार'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
        onChanged: (v) => setState(() => preference = v ?? preference),
      ),
      const SizedBox(height: 20),
      FilledButton.icon(
        onPressed: () async {
  if (details.text.trim().isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('कृपया अपनी जरूरत लिखें।')),
    );
    return;
  }
if (!profileRegistered) {
  final registered = await Navigator.push<bool>(
    context,
    MaterialPageRoute(
      builder: (_) => RegistrationPage(
        district: widget.district,
        locality: area.text.trim(),
        initialHelper: false,
        service: widget.service,
      ),
    ),
  );
if (registered != true || !mounted) return;
profileRegistered = true;
 
}

  try {
     await FirebaseService.createJob(
      title: widget.service,
      description: details.text.trim(),
      district: widget.district,
      locality: area.text.trim(),
      budget: budget.text.trim(),
      duration: duration.text.trim(),
      dateTime: dateTime.text.trim(),
      isJob: false,
    );

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('आपकी रिक्वेस्ट Firebase में सेव हो गई।')),
    );
    Navigator.pop(context);
  } catch (e) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('रिक्वेस्ट सेव नहीं हुई: $e')),
    );
  }
},
        icon: const Icon(Icons.arrow_forward),
        label: const Text('आगे बढ़ें और रजिस्ट्रेशन करें'),
        style: FilledButton.styleFrom(backgroundColor: brand, padding: const EdgeInsets.symmetric(vertical: 16)),
      ),
      const SizedBox(height: 10),
      const Text('नोट: इस स्क्रीन पर अभी रिक्वेस्ट Firebase में सेव नहीं होती। रजिस्ट्रेशन के बाद वास्तविक बुकिंग सुविधा जोड़नी बाकी है।', style: TextStyle(fontSize: 11, color: Colors.black54)),
    ]),
  );
}

class RegistrationPage extends StatefulWidget {
  final String district;
  final String locality;
  final bool initialHelper;
  final String? service;
  const RegistrationPage({super.key, required this.district, required this.locality, this.initialHelper = false, this.service});
  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final name = TextEditingController();
  final mobile = TextEditingController();
  final locality = TextEditingController();
  String? district;
  bool customer = true;
  bool helper = false;
  bool consent = false;
  bool saving = false;

  @override
  void initState() {
    super.initState();
    district = widget.district;
    locality.text = widget.locality;
    helper = widget.initialHelper;
    customer = !widget.initialHelper;
  }
  @override
  void dispose() { name.dispose(); mobile.dispose(); locality.dispose(); super.dispose(); }

  Future<void> submit() async {
    if (name.text.trim().isEmpty || mobile.text.trim().length != 10 || locality.text.trim().isEmpty || !(customer || helper) || !consent) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('कृपया सभी जरूरी जानकारी सही भरें और सहमति दें।')));
      return;
    }
    setState(() => saving = true);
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
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('रजिस्ट्रेशन जानकारी Firebase में सेव हो गई।')));
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('सेव नहीं हुआ: $e')));
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('रजिस्ट्रेशन'), backgroundColor: canvas),
    body: ListView(padding: const EdgeInsets.all(18), children: [
      const Text('Personal Help से जुड़ें', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800, color: ink)),
      const SizedBox(height: 5),
      const Text('अपनी जानकारी भरें। आपकी निजी जानकारी सार्वजनिक प्रोफाइल में नहीं दिखनी चाहिए।', style: TextStyle(color: Colors.black54, height: 1.4)),
      const SizedBox(height: 20),
      TextField(controller: name, textCapitalization: TextCapitalization.words, decoration: const InputDecoration(labelText: 'पूरा नाम *', prefixIcon: Icon(Icons.person_outline))),
      const SizedBox(height: 12),
      TextField(controller: mobile, keyboardType: TextInputType.phone, maxLength: 10, decoration: const InputDecoration(labelText: 'मोबाइल नंबर *', prefixIcon: Icon(Icons.phone_outlined), counterText: '')),
      const SizedBox(height: 12),
      DropdownButtonFormField<String>(
        value: district,
        isExpanded: true,
        decoration: const InputDecoration(labelText: 'जिला *', prefixIcon: Icon(Icons.location_city_outlined)),
        items: districts.map((d) => DropdownMenuItem(value: d, child: Text(d))).toList(),
        onChanged: (v) => setState(() => district = v),
      ),
      const SizedBox(height: 12),
      TextField(controller: locality, decoration: const InputDecoration(labelText: 'मोहल्ला / गाँव *', prefixIcon: Icon(Icons.place_outlined))),
      const SizedBox(height: 18),
      const Text('आप किस रूप में जुड़ना चाहते हैं?', style: TextStyle(fontWeight: FontWeight.w800, color: ink)),
      CheckboxListTile(value: customer, onChanged: (v) => setState(() => customer = v ?? false), contentPadding: EdgeInsets.zero, title: const Text('मुझे मदद चाहिए (ग्राहक)'), activeColor: brand),
      CheckboxListTile(value: helper, onChanged: (v) => setState(() => helper = v ?? false), contentPadding: EdgeInsets.zero, title: const Text('मैं मददगार बनकर काम करना चाहता/चाहती हूँ'), activeColor: brand),
      if (widget.service != null) Padding(padding: const EdgeInsets.only(bottom: 10), child: Text('चुनी गई सेवा: ${widget.service}', style: const TextStyle(color: brand, fontWeight: FontWeight.w700))),
      CheckboxListTile(value: consent, onChanged: (v) => setState(() => consent = v ?? false), contentPadding: EdgeInsets.zero, controlAffinity: ListTileControlAffinity.leading, title: const Text('मैं दी गई जानकारी के उपयोग से सहमत हूँ।', style: TextStyle(fontSize: 12)), activeColor: brand),
      const SizedBox(height: 12),
      FilledButton(
        onPressed: saving ? null : submit,
        style: FilledButton.styleFrom(backgroundColor: brand, padding: const EdgeInsets.symmetric(vertical: 16)),
        child: saving ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Text('रजिस्ट्रेशन सेव करें'),
      ),
      const SizedBox(height: 12),
      const Text('महत्वपूर्ण: यह अभी बेसिक प्रोफाइल सेव करता है। मोबाइल OTP सत्यापन, मददगार की सार्वजनिक सुरक्षित प्रोफाइल और बुकिंग सिस्टम अगला चरण है।', style: TextStyle(fontSize: 11, color: Colors.black54, height: 1.4)),
    ]),
  );
}
