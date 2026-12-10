import 'package:flutter/material.dart';

void main() {
  runApp(const PersonalHelpApp());
}

const List<String> districts = [
  'आगरा','अलीगढ़','अम्बेडकर नगर','अमेठी','अमरोहा','औरैया','अयोध्या',
  'आजमगढ़','बागपत','बहराइच','बलिया','बलरामपुर','बांदा','बाराबंकी',
  'बरेली','बस्ती','भदोही','बिजनौर','बदायूं','बुलंदशहर','चंदौली',
  'चित्रकूट','देवरिया','एटा','इटावा','फर्रुखाबाद','फतेहपुर','फिरोजाबाद',
  'गौतम बुद्ध नगर','गाजियाबाद','गाजीपुर','गोंडा','गोरखपुर','हमीरपुर',
  'हापुड़','हरदोई','हाथरस','जालौन','जौनपुर','झांसी','कन्नौज',
  'कानपुर देहात','कानपुर नगर','कासगंज','कौशाम्बी','कुशीनगर',
  'लखीमपुर खीरी','ललितपुर','लखनऊ','महाराजगंज','महोबा','मैनपुरी',
  'मथुरा','मऊ','मेरठ','मिर्जापुर','मुरादाबाद','मुजफ्फरनगर','पीलीभीत',
  'प्रतापगढ़','प्रयागराज','रायबरेली','रामपुर','सहारनपुर','संभल',
  'संत कबीर नगर','शाहजहांपुर','शामली','श्रावस्ती','सिद्धार्थनगर',
  'सीतापुर','सोनभद्र','सुल्तानपुर','उन्नाव','वाराणसी'
];

class ServiceItem {
  final String hi;
  final String en;
  final IconData icon;
  final String detail;
  const ServiceItem(this.hi, this.en, this.icon, this.detail);
}

const List<ServiceItem> serviceItems = [
  ServiceItem('व्यक्तिगत सहायता','Personal assistance',Icons.volunteer_activism,'जरूरत के समय साथ और छोटे व्यक्तिगत काम'),
  ServiceItem('सामान की डिलीवरी','Goods delivery',Icons.delivery_dining,'दुकान, घर या अन्य स्थान तक सामान पहुँचाना'),
  ServiceItem('अस्पताल सहायता','Hospital assistance',Icons.local_hospital,'अस्पताल में साथ, भोजन या जरूरी सामान'),
  ServiceItem('बुजुर्गों की मदद','Elderly assistance',Icons.elderly,'दैनिक कामों और आने-जाने में सहायता'),
  ServiceItem('बच्चों के काम','Children’s tasks',Icons.child_care,'टिफिन पहुँचाना और तय पिकअप/ड्रॉप'),
  ServiceItem('खरीदारी और छोटे काम','Shopping & errands',Icons.shopping_bag,'दवा, राशन और जरूरी सामान लाना'),
  ServiceItem('ड्राइवर सेवा','Driver services',Icons.drive_eta,'जरूरत के अनुसार ड्राइवर सेवा'),
  ServiceItem('वाहन संबंधी काम','Vehicle services',Icons.directions_car,'वाहन की देखभाल और संबंधित सहायता'),
  ServiceItem('इलेक्ट्रिशियन','Electrician',Icons.electrical_services,'बिजली और वायरिंग का काम'),
  ServiceItem('प्लंबर','Plumber',Icons.plumbing,'पानी की लाइन और फिटिंग'),
  ServiceItem('AC / कूलर मरम्मत','AC / cooler repair',Icons.ac_unit,'AC, कूलर और उपकरण मरम्मत'),
  ServiceItem('घरेलू काम','Household work',Icons.home,'सफाई, रसोई और घर के अन्य काम'),
  ServiceItem('मजदूरी / लोडिंग','Labour & loading',Icons.inventory_2,'लोडिंग, अनलोडिंग और मजदूरी'),
  ServiceItem('खेती-बाड़ी','Agriculture',Icons.agriculture,'खेत और कृषि से जुड़े काम'),
  ServiceItem('दुकान / ऑफिस काम','Shop & office work',Icons.store,'दुकान, गोदाम और ऑफिस सहायता'),
  ServiceItem('यात्रा में सहायता','Travel assistance',Icons.luggage,'यात्रा, सामान और पिकअप सहायता'),
  ServiceItem('टेक्निकल काम','Technical services',Icons.build,'मोबाइल, कंप्यूटर और अन्य तकनीकी काम'),
  ServiceItem('अन्य जरूरत','Other needs',Icons.more_horiz,'अपनी जरूरत खुद लिखें')
];

class PersonalHelpApp extends StatefulWidget {
  const PersonalHelpApp({super.key});
  @override
  State<PersonalHelpApp> createState() => _PersonalHelpAppState();
}

class _PersonalHelpAppState extends State<PersonalHelpApp> {
  bool english = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Personal Help',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFFF3FAF8),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      home: LanguagePage(
        english: english,
        onLanguageChanged: (value) => setState(() => english = value),
      ),
    );
  }
}

class LanguagePage extends StatelessWidget {
  final bool english;
  final ValueChanged<bool> onLanguageChanged;
  const LanguagePage({super.key, required this.english, required this.onLanguageChanged});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(radius: 42, child: Icon(Icons.handshake, size: 44)),
              const SizedBox(height: 18),
              const Text('Personal Help', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('पहले अपनी भाषा चुनें / Choose your language'),
              const SizedBox(height: 24),
              SizedBox(width: double.infinity, child: FilledButton(
                onPressed: () { onLanguageChanged(false); Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomePage(english: false))); },
                child: const Text('हिन्दी')),
              ),
              const SizedBox(height: 10),
              SizedBox(width: double.infinity, child: OutlinedButton(
                onPressed: () { onLanguageChanged(true); Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomePage(english: true))); },
                child: const Text('English')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  final bool english;
  const HomePage({super.key, required this.english});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? district;
  final areaController = TextEditingController();
  bool get en => widget.english;
  String t(String hi, String eng) => en ? eng : hi;

  @override
  void dispose() { areaController.dispose(); super.dispose(); }

  void openNeed(ServiceItem? service, {bool job = false}) {
    Navigator.push(context, MaterialPageRoute(builder: (_) =>
      NeedPage(english: en, district: district, area: areaController.text.trim(), service: service, isJob: job)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personal Help', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [IconButton(
          tooltip: t('भाषा बदलें','Change language'),
          icon: const Icon(Icons.language),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => LanguagePage(
            english: en, onLanguageChanged: (_) {}))),
        )],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.teal.shade50, borderRadius: BorderRadius.circular(18)),
            child: Column(children: [
              Text(t('आपका स्वागत है!','Welcome!'), style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(t('जरूरत के समय मदद अब आपके अपने क्षेत्र में','Find help and work opportunities in your area'), textAlign: TextAlign.center),
            ]),
          ),
          const SizedBox(height: 16),
          Card(child: Padding(padding: const EdgeInsets.all(14), child: Column(children: [
            Align(alignment: Alignment.centerLeft, child: Text(t('अपना क्षेत्र चुनें','Choose your area'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: district, isExpanded: true,
              decoration: InputDecoration(labelText: t('जिला चुनें','Select district')),
              items: districts.map((d) => DropdownMenuItem(value: d, child: Text(d))).toList(),
              onChanged: (v) => setState(() => district = v),
            ),
            const SizedBox(height: 12),
            TextField(controller: areaController, decoration: InputDecoration(
              labelText: t('गांव, कस्बा या मोहल्ला','Village, town or locality'),
              prefixIcon: const Icon(Icons.location_on))),
            const SizedBox(height: 10),
            Text(t('अभी आप सेवाएं देख सकते हैं। बुकिंग या काम पोस्ट करने पर रजिस्ट्रेशन होगा।',
              'Browse services freely. Registration is required only when you book or post work.'),
              style: const TextStyle(fontSize: 12, color: Colors.black54)),
          ]))),
          const SizedBox(height: 18),
          Text(t('आप क्या करना चाहते हैं?','What would you like to do?'), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(child: FilledButton.icon(onPressed: () => openNeed(null), icon: const Icon(Icons.person_search), label: Text(t('काम करवाना है','Get help'), textAlign: TextAlign.center))),
            const SizedBox(width: 10),
            Expanded(child: OutlinedButton.icon(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RegistrationPage(english: en))), icon: const Icon(Icons.work), label: Text(t('काम ढूँढ़ना है','Find work'), textAlign: TextAlign.center))),
          ]),
          const SizedBox(height: 22),
          Text(t('सेवाएं देखें','Explore services'), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
            itemCount: serviceItems.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 1.13, crossAxisSpacing: 10, mainAxisSpacing: 10),
            itemBuilder: (context, index) {
              final item = serviceItems[index];
              return Card(clipBehavior: Clip.antiAlias, child: InkWell(
                onTap: () => openNeed(item),
                child: Padding(padding: const EdgeInsets.all(12), child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(item.icon, size: 34, color: Colors.teal),
                    const SizedBox(height: 8),
                    Text(en ? item.en : item.hi, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(item.detail, maxLines: 2, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, color: Colors.black54)),
                  ],
                )),
              ));
            },
          ),
          const SizedBox(height: 18),
          Card(child: Padding(padding: const EdgeInsets.all(14), child: Column(children: [
            Text(t('नौकरी / काम पोस्ट करें','Post a job / work'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(t('दैनिक, पार्ट-टाइम, फुल-टाइम या महीने के काम की जानकारी दें।',
              'Post daily, part-time, full-time or monthly work opportunities.'), textAlign: TextAlign.center),
            const SizedBox(height: 10),
            SizedBox(width: double.infinity, child: OutlinedButton.icon(
              onPressed: () => openNeed(null, job: true),
              icon: const Icon(Icons.post_add), label: Text(t('काम पोस्ट करें','Post work')))),
          ]))),
          const SizedBox(height: 12),
          Text(t('शुरुआत हरदोई से; सेवा क्षेत्र को आगे अन्य जिलों तक बढ़ाया जा सकता है।',
            'Starting in Hardoi, with service areas expandable to more districts.'),
            textAlign: TextAlign.center, style: const TextStyle(color: Colors.black54)),
        ],
      ),
    );
  }
}

class NeedPage extends StatefulWidget {
  final bool english;
  final String? district;
  final String area;
  final ServiceItem? service;
  final bool isJob;
  const NeedPage({super.key, required this.english, required this.district, required this.area, required this.service, required this.isJob});
  @override
  State<NeedPage> createState() => _NeedPageState();
}

class _NeedPageState extends State<NeedPage> {
  final details = TextEditingController();
  final dateTime = TextEditingController();
  final duration = TextEditingController();
  final budget = TextEditingController();
  bool photoAdded = false;
  String? genderPreference;
  String t(String hi, String en) => widget.english ? en : hi;

  @override
  void dispose() { details.dispose(); dateTime.dispose(); duration.dispose(); budget.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final title = widget.isJob ? t('काम / नौकरी की जानकारी','Job details') :
      (widget.service == null ? t('अपनी जरूरत बताएं','Describe what you need') :
      (widget.english ? widget.service!.en : widget.service!.hi));
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Text(widget.isJob ? t('काम देने की जानकारी भरें','Enter work opportunity details') : t('आपकी जरूरत की जानकारी','Tell us what help you need'),
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        if (widget.district != null || widget.area.isNotEmpty)
          Text('${widget.district ?? ''}${widget.area.isNotEmpty ? ' • ${widget.area}' : ''}', style: const TextStyle(color: Colors.black54)),
        const SizedBox(height: 14),
        TextField(controller: details, minLines: 4, maxLines: 6, decoration: InputDecoration(
          labelText: t('काम / जरूरत का पूरा विवरण लिखें','Describe the task or job'),
          hintText: t('क्या काम है, कहाँ करना है और क्या जरूरी है?','What is the task, where is it, and what is needed?'))),
        const SizedBox(height: 12),
        TextField(controller: dateTime, decoration: InputDecoration(
          labelText: t('काम की तारीख और समय','Date and time'),
          prefixIcon: const Icon(Icons.calendar_month))),
        const SizedBox(height: 12),
        if (!widget.isJob) TextField(controller: duration, decoration: InputDecoration(
          labelText: t('कितने घंटे / कितनी देर के लिए?','How many hours / how long?'),
          prefixIcon: const Icon(Icons.timer))),
        if (!widget.isJob) const SizedBox(height: 12),
        TextField(controller: budget, keyboardType: TextInputType.number, decoration: InputDecoration(
          labelText: t('बजट / भुगतान (वैकल्पिक)','Budget / payment (optional)'),
          prefixIcon: const Icon(Icons.currency_rupee))),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          value: genderPreference,
          decoration: InputDecoration(labelText: t('मददगार की पसंद (वैकल्पिक)','Helper preference (optional)')),
          items: [
            DropdownMenuItem(value: 'कोई भी', child: Text(t('कोई भी','Anyone'))),
            DropdownMenuItem(value: 'महिला', child: Text(t('महिला मददगार','Woman helper'))),
            DropdownMenuItem(value: 'पुरुष', child: Text(t('पुरुष मददगार','Man helper'))),
          ],
          onChanged: (v) => setState(() => genderPreference = v),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => setState(() => photoAdded = !photoAdded),
          icon: Icon(photoAdded ? Icons.check_circle : Icons.add_a_photo),
          label: Text(photoAdded ? t('फोटो का विकल्प चुना गया (डेमो)','Photo option selected (demo)') : t('फोटो जोड़ें (अगले चरण में सक्रिय होगा)','Add photo (will be enabled in next step)')),
        ),
        const SizedBox(height: 8),
        Text(t('निजी मोबाइल नंबर और पूरा पता सार्वजनिक नहीं दिखाया जाएगा। अभी यह केवल फॉर्म का नमूना है; जानकारी सर्वर पर सेव या किसी मददगार को भेजी नहीं जाती।',
          'Your private phone number and full address will not be public. This is a form preview only; nothing is saved to a server or sent to a helper yet.'),
          style: const TextStyle(fontSize: 12, color: Colors.black54)),
        const SizedBox(height: 16),
        SizedBox(width: double.infinity, child: FilledButton(
          onPressed: () {
            if (details.text.trim().isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t('कृपया काम का विवरण लिखें।','Please enter the task details.'))));
              return;
            }
            Navigator.push(context, MaterialPageRoute(builder: (_) => RegistrationPage(english: widget.english)));
          },
          child: Text(t('आगे बढ़ें और रजिस्ट्रेशन करें','Continue to registration')),
        )),
      ]),
    );
  }
}

class RegistrationPage extends StatefulWidget {
  final bool english;
  const RegistrationPage({super.key, required this.english});
  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final keyForm = GlobalKey<FormState>();
  final name = TextEditingController();
  final mobile = TextEditingController();
  final locality = TextEditingController();
  String? district;
  bool customer = true;
  bool helper = false;
  bool consent = false;
  String? gender;
  String t(String hi, String en) => widget.english ? en : hi;

  @override
  void dispose() { name.dispose(); mobile.dispose(); locality.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t('खाता रजिस्ट्रेशन','Account registration'))),
      body: Form(key: keyForm, child: ListView(padding: const EdgeInsets.all(16), children: [
        Text(t('एक ही खाते से दोनों काम कर सकते हैं','One account can be used for both roles'),
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(t('अपनी जरूरत के अनुसार ग्राहक, मददगार या दोनों चुनें।','Choose customer, helper, or both as needed.')),
        const SizedBox(height: 14),
        TextFormField(controller: name, decoration: InputDecoration(labelText: t('नाम','Name')),
          validator: (v) => v == null || v.trim().isEmpty ? t('नाम लिखें','Enter your name') : null),
        const SizedBox(height: 12),
        TextFormField(controller: mobile, keyboardType: TextInputType.phone, maxLength: 10,
          decoration: InputDecoration(labelText: t('मोबाइल नंबर','Mobile number')),
          validator: (v) => v == null || !RegExp(r'^[6-9][0-9]{9}$').hasMatch(v) ? t('सही 10 अंकों का नंबर लिखें','Enter a valid 10-digit number') : null),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: district, isExpanded: true,
          decoration: InputDecoration(labelText: t('जिला','District')),
          items: districts.map((d) => DropdownMenuItem(value: d, child: Text(d))).toList(),
          onChanged: (v) => setState(() => district = v),
          validator: (v) => v == null ? t('जिला चुनें','Select a district') : null,
        ),
        const SizedBox(height: 12),
        TextFormField(controller: locality, decoration: InputDecoration(labelText: t('गांव / कस्बा / मोहल्ला','Village / town / locality')),
          validator: (v) => v == null || v.trim().isEmpty ? t('अपना क्षेत्र लिखें','Enter your locality') : null),
        const SizedBox(height: 14),
        Text(t('खाते की भूमिका','Account roles'), style: const TextStyle(fontWeight: FontWeight.bold)),
        CheckboxListTile(contentPadding: EdgeInsets.zero, value: customer, onChanged: (v) => setState(() => customer = v ?? false),
          title: Text(t('मुझे काम करवाना है (ग्राहक)','I need work done (Customer)'))),
        CheckboxListTile(contentPadding: EdgeInsets.zero, value: helper, onChanged: (v) => setState(() => helper = v ?? false),
          title: Text(t('मुझे काम करना है (मददगार)','I want to provide services (Helper)'))),
        if (helper) ...[
          DropdownButtonFormField<String>(
            value: gender, decoration: InputDecoration(labelText: t('लिंग (वैकल्पिक)','Gender (optional)')),
            items: [
              DropdownMenuItem(value: 'पुरुष', child: Text(t('पुरुष','Man'))),
              DropdownMenuItem(value: 'महिला', child: Text(t('महिला','Woman'))),
              DropdownMenuItem(value: 'अन्य', child: Text(t('अन्य','Other'))),
          ], onChanged: (v) => setState(() => gender = v)),
        ],
        const SizedBox(height: 8),
        CheckboxListTile(contentPadding: EdgeInsets.zero, value: consent, onChanged: (v) => setState(() => consent = v ?? false),
          title: Text(t('मैं समझता/समझती हूं कि यह जानकारी खाते के लिए उपयोग होगी।','I agree that this information will be used for my account.'))),
        const SizedBox(height: 12),
        SizedBox(width: double.infinity, child: FilledButton(
          onPressed: () {
            if (!keyForm.currentState!.validate()) return;
            if (!customer && !helper) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t('कम से कम एक भूमिका चुनें।','Choose at least one role.'))));
              return;
            }
            if (!consent) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t('कृपया सहमति दें।','Please provide consent.'))));
              return;
            }
            showDialog(context: context, builder: (_) => AlertDialog(
              title: Text(t('फॉर्म तैयार है','Form checked')),
              content: Text(t('जानकारी सही प्रारूप में है। अभी सर्वर, OTP और सुरक्षित डेटाबेस नहीं जुड़े हैं, इसलिए खाता वास्तव में बना या सेव नहीं हुआ है।',
                'The form looks valid. Server, OTP and secure database are not connected yet, so no account has actually been created or saved.')),
              actions: [TextButton(onPressed: () { Navigator.pop(context); Navigator.pop(context); }, child: const Text('OK'))],
            ));
          },
          child: Text(t('फॉर्म जाँचें','Validate form')),
        )),
        const SizedBox(height: 10),
        Text(t('सुरक्षा: आधार नंबर, PAN, बैंक विवरण या पूरा घर का पता इस शुरुआती फॉर्म में न भरें। इन्हें सार्वजनिक प्रोफाइल में नहीं दिखाना चाहिए।',
          'Safety: Do not enter Aadhaar, PAN, bank details or your full home address in this initial form. Such details should never appear on a public profile.'),
          style: const TextStyle(fontSize: 12, color: Colors.black54)),
      ])),
    );
  }
}
