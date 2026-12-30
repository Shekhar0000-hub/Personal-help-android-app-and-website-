import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart' show Firebase;
import 'firebase_options.dart';
import 'firebase_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const PersonalHelpApp());
}

const Color brand = Color(0xFF9E263D);
const Color rose = Color(0xFFD97991);
const Color ink = Color(0xFF54202C);
const Color canvas = Color(0xFFFFF7F2);
const Color paleRose = Color(0xFFFBE7EA);

bool profileRegistered = false;

const List<String> districts = [
  'हरदोई', 'लखनऊ', 'शाहजहांपुर', 'सीतापुर',
  'लखीमपुर खीरी', 'कानपुर नगर', 'कानपुर देहात',
  'बरेली', 'उन्नाव', 'रायबरेली', 'फर्रुखाबाद',
  'कन्नौज', 'आगरा', 'अलीगढ़', 'अयोध्या',
  'आजमगढ़', 'प्रयागराज', 'वाराणसी', 'गोरखपुर',
  'मेरठ', 'गाजियाबाद', 'नोएडा', 'मुरादाबाद',
  'सुल्तानपुर', 'जौनपुर', 'अन्य जिला'
];

class ServiceItem {
  final String name;
  final IconData icon;
  final String description;

  const ServiceItem(this.name, this.icon, this.description);
}

const List<ServiceItem> serviceItems = [
  ServiceItem('अस्पताल सहायता', Icons.local_hospital_outlined, 'मरीज की देखभाल'),
  ServiceItem('बुजुर्गों की मदद', Icons.elderly_outlined, 'दैनिक जरूरतों में सहयोग'),
  ServiceItem('सामान डिलीवरी', Icons.delivery_dining, 'सामान पहुँचाना'),
  ServiceItem('खरीदारी व घरेलू काम', Icons.shopping_bag_outlined, 'बाजार और घर के काम'),
  ServiceItem('ड्राइवर सेवा', Icons.directions_car_outlined, 'ड्राइवर की जरूरत'),
  ServiceItem('बच्चों के काम', Icons.child_care_outlined, 'बच्चों की सहायता'),
  ServiceItem('इलेक्ट्रिशियन', Icons.electrical_services_outlined, 'बिजली का काम'),
  ServiceItem('प्लंबर', Icons.plumbing_outlined, 'पानी और फिटिंग'),
  ServiceItem('AC / कूलर मरम्मत', Icons.ac_unit_outlined, 'कूलिंग उपकरण'),
  ServiceItem('घर की सफाई', Icons.cleaning_services_outlined, 'सफाई का काम'),
  ServiceItem('खाना / टिफिन', Icons.restaurant_outlined, 'खाना और टिफिन'),
  ServiceItem('मजदूरी / लोडिंग', Icons.construction_outlined, 'मजदूरी और सामान'),
  ServiceItem('खेती के काम', Icons.agriculture_outlined, 'कृषि संबंधी सहायता'),
  ServiceItem('वाहन संबंधी काम', Icons.two_wheeler_outlined, 'वाहन की जरूरत'),
  ServiceItem('दुकान / ऑफिस काम', Icons.storefront_outlined, 'दुकान और ऑफिस'),
  ServiceItem('मोबाइल / कंप्यूटर', Icons.devices_outlined, 'तकनीकी सहायता'),
  ServiceItem('बढ़ई / पेंटर', Icons.handyman_outlined, 'मरम्मत और पेंट'),
  ServiceItem('यात्रा सहायता', Icons.luggage_outlined, 'यात्रा में मदद'),
  ServiceItem('अन्य जरूरत', Icons.more_horiz, 'अपनी जरूरत लिखें'),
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
        colorScheme: ColorScheme.fromSeed(
          seedColor: brand,
          primary: brand,
          secondary: rose,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: canvas,
          foregroundColor: ink,
          surfaceTintColor: Colors.transparent,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 15,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFE9C9CE)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: brand, width: 1.5),
          ),
        ),
      ),
      home: const LanguagePage(),
    );
  }
}
class OTPPage extends StatefulWidget {
  const OTPPage({super.key});

  @override
  State<OTPPage> createState() => _OTPPageState();
}

class _OTPPageState extends State<OTPPage> {
  final phoneController = TextEditingController();
  final otpController = TextEditingController();

  ConfirmationResult? webConfirmation;
  String verificationId = '';
  bool codeSent = false;
  bool sending = false;
  bool verifying = false;
  bool openingRegistration = false;

  @override
  void dispose() {
    phoneController.dispose();
    otpController.dispose();
    super.dispose();
  }

  void message(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

 
  Future<void> continueAfterLogin() async {
    if (!mounted || openingRegistration) return;

    openingRegistration = true;

    try {
      await FirebaseService.ensureSignedIn();

      final profile = await FirebaseService.getMyProfile();

      if (!mounted) return;

      if (profile != null) {
        profileRegistered = true;

        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (_) => const HomePage(),
          ),
          (route) => false,
        );

        return;
      }

      final result = await Navigator.push<bool>(
        context,
        MaterialPageRoute(
          builder: (_) => RegistrationPage(
            district: 'हरदोई',
            locality: '',
          ),
        ),
      );

      if (!mounted) return;

      if (result == true) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (_) => const HomePage(),
          ),
          (route) => false,
        );
      }
    } catch (e) {
      message('प्रोफाइल जाँच में समस्या: $e');
    } finally {
      openingRegistration = false;
    }
  }


  Future<void> sendOtp() async {
    final phone = phoneController.text.trim();

    if (!RegExp(r'^[0-9]{10}$').hasMatch(phone)) {
      message('कृपया सही 10 अंकों का मोबाइल नंबर डालें।');
      return;
    }

    setState(() => sending = true);

    try {
      if (kIsWeb) {
        webConfirmation =
            await FirebaseAuth.instance.signInWithPhoneNumber(
          '+91$phone',
        );

        if (!mounted) return;
        setState(() {
          codeSent = true;
          sending = false;
        });
        message('OTP भेज दिया गया है।');
      } else {
        await FirebaseAuth.instance.verifyPhoneNumber(
          phoneNumber: '+91$phone',
          verificationCompleted: (credential) async {
            await FirebaseAuth.instance.signInWithCredential(credential);
            await continueAfterLogin();
          },
          verificationFailed: (error) {
            message('OTP नहीं भेजा गया: ${error.message}');
            if (mounted) setState(() => sending = false);
          },
          codeSent: (id, token) {
            if (!mounted) return;
            setState(() {
              verificationId = id;
              codeSent = true;
              sending = false;
            });
            message('OTP भेज दिया गया है।');
          },
          codeAutoRetrievalTimeout: (id) {
            verificationId = id;
          },
        );
      }
    } catch (e) {
      message('समस्या: $e');
      if (mounted) setState(() => sending = false);
    }
  }

  Future<void> verifyOtp() async {
    final code = otpController.text.trim();

    if (!RegExp(r'^[0-9]{6}$').hasMatch(code)) {
      message('6 अंकों का OTP डालिए।');
      return;
    }

    setState(() => verifying = true);

    try {
      if (kIsWeb) {
        if (webConfirmation == null) {
          message('पहले OTP मंगाइए।');
          return;
        }
        await webConfirmation!.confirm(code);
      } else {
        if (verificationId.isEmpty) {
          message('पहले OTP मंगाइए।');
          return;
        }
        final credential = PhoneAuthProvider.credential(
          verificationId: verificationId,
          smsCode: code,
        );
        await FirebaseAuth.instance.signInWithCredential(credential);
      }

      final verifiedPhone =
          FirebaseAuth.instance.currentUser?.phoneNumber ?? '';

      if (!verifiedPhone.endsWith(phoneController.text.trim())) {
        message('मोबाइल नंबर सत्यापित नहीं हुआ।');
        return;
      }

      await continueAfterLogin();
    } on FirebaseAuthException catch (e) {
      message('OTP सत्यापन में समस्या: ${e.message}');
    } catch (e) {
      message('समस्या: $e');
    } finally {
      if (mounted) setState(() => verifying = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: canvas,
      appBar: AppBar(
        title: const Text('मोबाइल सत्यापन'),
        backgroundColor: brand,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Icon(
                  Icons.phone_android,
                  size: 65,
                  color: brand,
                ),
                const SizedBox(height: 20),
                const Text(
                  'मोबाइल नंबर डालें',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: ink,
                  ),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  maxLength: 10,
                  decoration: const InputDecoration(
                    labelText: '10 अंकों का मोबाइल नंबर',
                    prefixText: '+91 ',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: sending ? null : sendOtp,
                    child: Text(
                      sending ? 'OTP भेजा जा रहा है...' : 'OTP भेजें',
                    ),
                  ),
                ),
                if (codeSent) ...[
                  const SizedBox(height: 25),
                  TextField(
                    controller: otpController,
                    keyboardType: TextInputType.number,
                    maxLength: 6,
                    decoration: const InputDecoration(
                      labelText: '6 अंकों का OTP डालें',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: verifying ? null : verifyOtp,
                      child: Text(
                        verifying ? 'जाँच हो रही है...' : 'OTP सत्यापित करें',
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        codeSent = false;
                        otpController.clear();
                      });
                    },
                    child: const Text('मोबाइल नंबर बदलें'),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
class LanguagePage extends StatelessWidget {
  const LanguagePage({super.key});

  void openHome(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const OTPPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: canvas,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.volunteer_activism,
                  size: 75,
                  color: brand,
                ),
                const SizedBox(height: 18),
                const Text(
                  'PERSONAL HELP',
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                    color: brand,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'अपनी भाषा चुनें',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: ink,
                  ),
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () => openHome(context),
                    child: const Text(
                      'हिंदी',
                      style: TextStyle(fontSize: 19),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: OutlinedButton(
                    onPressed: () => openHome(context),
                    child: const Text(
                      'English',
                      style: TextStyle(fontSize: 19),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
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

  void openNeed(String service) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => NeedPage(
          service: service,
          district: district,
          locality: areaController.text.trim(),
        ),
      ),
    );
  }

  void openRegistration({bool helper = false}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RegistrationPage(
          district: district,
          locality: areaController.text.trim(),
          initialHelper: helper,
        ),
      ),
    );
  }
  
  Future<void> openProfile() async {
    try {
      final profile = await FirebaseService.getMyProfile();

      if (!mounted) return;

      if (profile == null) {
        openRegistration();
        return;
      }

      final name = profile['name']?.toString() ?? '';
      final mobile = profile['mobile']?.toString() ?? '';
      final district = profile['district']?.toString() ?? '';
      final locality = profile['locality']?.toString() ?? '';
      final customer = profile['customer'] == true;
      final helper = profile['helper'] == true;

      showDialog(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('मेरी प्रोफाइल'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                leading: const Icon(Icons.person),
                title: const Text('नाम'),
                subtitle: Text(name),
              ),
              ListTile(
                leading: const Icon(Icons.phone),
                title: const Text('मोबाइल'),
                subtitle: Text(mobile),
              ),
              ListTile(
                leading: const Icon(Icons.location_city),
                title: const Text('जिला'),
                subtitle: Text(district),
              ),
              ListTile(
                leading: const Icon(Icons.location_on),
                title: const Text('क्षेत्र'),
                subtitle: Text(locality),
              ),
              ListTile(
                leading: const Icon(Icons.work),
                title: const Text('भूमिका'),
                subtitle: Text(
                  customer && helper
                      ? 'ग्राहक और मददगार'
                      : helper
                          ? 'मददगार'
                          : 'ग्राहक',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('बंद करें'),
            ),
          ],
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('प्रोफाइल नहीं खुली: $e')),
      );
    }
  }

  void openHelperRequests() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const HelperRequestsPage(),
      ),
    );
  }
    void openPartnerPlan() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const PartnerPlanPage(),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    final aliases = {
      'ड्राइवर सेवा': 'driver driving car चालक',
      'अस्पताल सहायता': 'hospital patient',
      'बुजुर्गों की मदद': 'elderly old age',
      'सामान डिलीवरी': 'delivery parcel',
      'इलेक्ट्रिशियन': 'electrician electrical',
      'प्लंबर': 'plumber plumbing',
      'घर की सफाई': 'cleaning',
      'खाना / टिफिन': 'food tiffin',
    };

    final query = search.trim().toLowerCase();

    final filtered = serviceItems.where((s) {
      final words = aliases[s.name] ?? '';
      return '${s.name} ${s.description} $words'
          .toLowerCase().contains(query);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [brand, rose],
                ),
                borderRadius: BorderRadius.circular(13),
              ),
              child: const Icon(
                Icons.handshake_rounded,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Personal Help',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: ink,
                  ),
                ),
                Text(
                  'आपकी मदद, आपके अपने शहर में',
                  style: TextStyle(fontSize: 10, color: Colors.black54),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: openProfile,
            icon: const Icon(Icons.account_circle_outlined, color: brand),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF8E2038),
                    Color(0xFFC65370),
                    Color(0xFFD98298),
                  ],
                ),
                borderRadius: BorderRadius.circular(26),
                boxShadow: [
                  BoxShadow(
                    color: brand.withOpacity(.18),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'HELP WHEN YOU NEED IT',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'हर जरूरत में\nआपके साथ मददगार',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 27,
                      height: 1.2,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'घर, अस्पताल, बाजार या काम की जगह — अपनी जरूरत के अनुसार मदद पाएँ।',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: _HeroButton(
                          label: 'मुझे मदद चाहिए',
                          icon: Icons.search,
                          onTap: () => openNeed('अन्य जरूरत'),
                        ),
                      ),
                                          
                      const SizedBox(width: 10),
                      Expanded(
                        child: _HeroButton(
                          label: 'मुझे काम चाहिए',
                          icon: Icons.work_outline,
                          outlined: true,
                          onTap: () => openRegistration(helper: true),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: openHelperRequests,
                      icon: const Icon(Icons.work_outline),
                      label: const Text('मददगार के लिए उपलब्ध काम देखें'),
                      style: FilledButton.styleFrom(
                        backgroundColor: brand,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                    ),
                   ), 
                     
                 
                ],
              ),
            ),
            const SizedBox(height: 22),
            const _SectionHeading(
              title: 'अपना क्षेत्र चुनें',
              subtitle: 'अपने आसपास मदद पाने के लिए',
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: district,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'जिला',
                      prefixIcon: Icon(Icons.location_city_outlined),
                    ),
                    items: districts.map((d) {
                      return DropdownMenuItem(
                        value: d,
                        child: Text(d, overflow: TextOverflow.ellipsis),
                      );
                    }).toList(),
                    onChanged: (v) {
                      setState(() => district = v ?? district);
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: areaController,
                    decoration: const InputDecoration(
                      labelText: 'मोहल्ला / गाँव',
                      prefixIcon: Icon(Icons.place_outlined),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const _SectionHeading(
              title: 'किस काम के लिए मदद चाहिए?',
              subtitle: 'सेवा चुनें और अपनी जरूरत बताएँ',
            ),
            const SizedBox(height: 12),
            TextField(
              controller: searchController,
              onChanged: (v) => setState(() => search = v),
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'ड्राइवर, अस्पताल, सफाई आदि खोजें',
              ),
            ),
            const SizedBox(height: 14),
            if (filtered.isEmpty)
              const Center(child: Text('कोई सेवा नहीं मिली।'))
            else
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filtered.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: .88,
                ),
                itemBuilder: (context, index) {
                  final item = filtered[index];
                  return InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () => openNeed(item.name),
                    child: Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: const Color(0xFFF0D9DD)),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: 43,
                            width: 43,
                            decoration: BoxDecoration(
                              color: paleRose,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(item.icon, color: brand, size: 23),
                          ),
                          const SizedBox(height: 9),
                          Text(
                            item.name,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: ink,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                color: paleRose,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                children: [
                  Icon(Icons.verified_user_outlined, color: brand, size: 28),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'सुरक्षा और भरोसा',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            color: ink,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'आपकी निजी जानकारी सार्वजनिक रूप से नहीं दिखाई जानी चाहिए।',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const Center(
              child: Text(
                'शुरुआत हरदोई से, सेवा क्षेत्र पूरे उत्तर प्रदेश तक',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11, color: Colors.black45),
              ),
            ),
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

  const _HeroButton({
    required this.label,
    required this.icon,
    required this.onTap,
    this.outlined = false,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 17),
      label: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
      ),
      style: OutlinedButton.styleFrom(
        foregroundColor: outlined ? Colors.white : brand,
        backgroundColor:
            outlined ? Colors.white.withOpacity(.12) : Colors.white,
        side: BorderSide(
          color: outlined ? Colors.white.withOpacity(.55) : Colors.white,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  final String title;
  final String subtitle;

  const _SectionHeading({
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: ink,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          subtitle,
          style: const TextStyle(fontSize: 11, color: Colors.black54),
        ),
      ],
    );
  }
}

class NeedPage extends StatefulWidget {
  final String service;
  final String district;
  final String locality;

  const NeedPage({
    super.key,
    required this.service,
    required this.district,
    required this.locality,
  });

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
  bool saving = false;

  @override
  void initState() {
    super.initState();
    area.text = widget.locality;
  }

  @override
  void dispose() {
    details.dispose();
    dateTime.dispose();
    duration.dispose();
    budget.dispose();
    area.dispose();
    super.dispose();
  }

  
Future<void> submitJob() async {
  if (details.text.trim().isEmpty || area.text.trim().isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('कृपया काम का विवरण और अपना क्षेत्र भरें।'),
      ),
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

    if (!mounted || registered != true) return;
    profileRegistered = true;
  }

  setState(() => saving = true);

  try {
    final jobId = await FirebaseService.createJob(
      title: widget.service,
      description: details.text.trim(),
      district: widget.district,
      locality: area.text.trim(),
      budget: budget.text.trim(),
      duration: duration.text.trim(),
      dateTime: dateTime.text.trim(),
      preference: preference,
      isJob: false,
    );

    if (!mounted) return;

    Navigator.pushReplacement(
  context,
  MaterialPageRoute(
    builder: (_) => HelperListPage(
      district: widget.district,
      jobId: jobId,
    ),
  ),
);
  } catch (e) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('रिक्वेस्ट सेव नहीं हुई: $e')),
    );
  } finally {
    if (mounted) setState(() => saving = false);
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('अपनी जरूरत बताएँ'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Text(
            widget.service,
            style: const TextStyle(
              fontSize: 23,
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
            decoration: const InputDecoration(
              labelText: 'मोहल्ला / गाँव *',
            ),
          ),
          const SizedBox(height: 12),

          TextField(
            controller: dateTime,
            decoration: const InputDecoration(
              labelText: 'कब मदद चाहिए?',
              hintText: 'जैसे कल सुबह 10 बजे',
            ),
          ),
          const SizedBox(height: 12),

          TextField(
            controller: duration,
            decoration: const InputDecoration(
              labelText: 'कितने समय के लिए?',
              hintText: 'जैसे 2 घंटे या पूरा दिन',
            ),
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
            decoration: const InputDecoration(
              labelText: 'मददगार की पसंद',
            ),
            items: const [
              'कोई भी मददगार',
              'महिला मददगार',
              'पुरुष मददगार',
            ].map((e) {
              return DropdownMenuItem(
                value: e,
                child: Text(e),
              );
            }).toList(),
            onChanged: (v) {
              setState(() => preference = v ?? preference);
            },
          ),
          const SizedBox(height: 22),

          FilledButton.icon(
            onPressed: saving ? null : submitJob,
            icon: saving
                ? const SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.send_rounded),
            label: Text(
              saving ? 'रिक्वेस्ट सेव हो रही है...' : 'रिक्वेस्ट भेजें',
            ),
            style: FilledButton.styleFrom(
              backgroundColor: brand,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 17),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'आपकी रिक्वेस्ट सेव होने के बाद मददगार से जुड़ने की सुविधा अगले चरण में जोड़ी जाएगी।',
            style: TextStyle(
              fontSize: 11,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}

class RegistrationPage extends StatefulWidget {
  final String district;
  final String locality;
  final bool initialHelper;
  final String? service;

  const RegistrationPage({
    super.key,
    required this.district,
    required this.locality,
    this.initialHelper = false,
    this.service,
  });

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
  void dispose() {
    name.dispose();
    mobile.dispose();
    locality.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    final phone = mobile.text.trim();

    if (name.text.trim().isEmpty ||
        !RegExp(r'^[0-9]{10}$').hasMatch(phone) ||
        locality.text.trim().isEmpty ||
        !(customer || helper) ||
        !consent) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'कृपया नाम, सही 10 अंकों का मोबाइल नंबर, क्षेत्र और सहमति भरें।',
          ),
        ),
      );
      return;
    }

    setState(() => saving = true);

    try {
      await FirebaseService.saveProfile(
        name: name.text.trim(),
        mobile: phone,
        district: district ?? 'हरदोई',
        locality: locality.text.trim(),
        customer: customer,
        helper: helper,
      );

      if (!mounted) return;

      profileRegistered = true;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('रजिस्ट्रेशन जानकारी सेव हो गई।'),
        ),
      );

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('सेव नहीं हुआ: $e')),
      );
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('रजिस्ट्रेशन'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'Personal Help से जुड़ें',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.w800,
              color: ink,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'अपनी जानकारी भरें। आपकी निजी जानकारी सार्वजनिक रूप से नहीं दिखनी चाहिए।',
            style: TextStyle(
              color: Colors.black54,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 20),

          TextField(
            controller: name,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(
              labelText: 'पूरा नाम *',
              prefixIcon: Icon(Icons.person_outline),
            ),
          ),
          const SizedBox(height: 12),

          TextField(
            controller: mobile,
            keyboardType: TextInputType.phone,
            maxLength: 10,
            decoration: const InputDecoration(
              labelText: 'मोबाइल नंबर *',
              prefixIcon: Icon(Icons.phone_outlined),
              counterText: '',
            ),
          ),
          const SizedBox(height: 12),

          DropdownButtonFormField<String>(
            value: district,
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'जिला *',
              prefixIcon: Icon(Icons.location_city_outlined),
            ),
            items: districts.map((d) {
              return DropdownMenuItem(
                value: d,
                child: Text(d),
              );
            }).toList(),
            onChanged: (v) {
              setState(() => district = v);
            },
          ),
          const SizedBox(height: 12),

          TextField(
            controller: locality,
            decoration: const InputDecoration(
              labelText: 'मोहल्ला / गाँव *',
              prefixIcon: Icon(Icons.place_outlined),
            ),
          ),
          const SizedBox(height: 18),

          const Text(
            'आप किस रूप में जुड़ना चाहते हैं?',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: ink,
            ),
          ),

          CheckboxListTile(
            value: customer,
            onChanged: (v) {
              setState(() => customer = v ?? false);
            },
            contentPadding: EdgeInsets.zero,
            title: const Text('मुझे मदद चाहिए (ग्राहक)'),
            activeColor: brand,
          ),

          CheckboxListTile(
            value: helper,
            onChanged: (v) {
              setState(() => helper = v ?? false);
            },
            contentPadding: EdgeInsets.zero,
            title: const Text('मैं मददगार बनकर काम करना चाहता/चाहती हूँ'),
            activeColor: brand,
          ),
                     
          if (helper)
            Padding(
              padding: const EdgeInsets.only(
                left: 4,
                right: 4,
                bottom: 14,
              ),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PartnerPlanPage(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.workspace_premium),
                  label: const Text(
                    'मददगार सब्सक्रिप्शन प्लान देखें',
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: brand,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: 15,
                    ),
                  ),
                ),
              ),
            ),

          if (widget.service != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(
                'चुनी गई सेवा: ${widget.service}',
                style: const TextStyle(
                  color: brand,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

          CheckboxListTile(
            value: consent,
            onChanged: (v) {
              setState(() => consent = v ?? false);
            },
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            title: const Text(
              'मैं दी गई जानकारी के उपयोग से सहमत हूँ।',
              style: TextStyle(fontSize: 12),
            ),
            activeColor: brand,
          ),

          const SizedBox(height: 12),

          FilledButton(
            onPressed: saving ? null : submit,
            style: FilledButton.styleFrom(
              backgroundColor: brand,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: saving
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Text('रजिस्ट्रेशन सेव करें'),
          ),

          const SizedBox(height: 12),

          const Text(
            'महत्वपूर्ण: यह बेसिक प्रोफाइल सेव करता है। मोबाइल OTP सत्यापन, डुप्लीकेट मोबाइल रोकना और बुकिंग सिस्टम अलग से जोड़ना बाकी है।',
            style: TextStyle(
              fontSize: 11,
              color: Colors.black54,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class HelperRequestsPage extends StatefulWidget {
  const HelperRequestsPage({super.key});

  @override
  State<HelperRequestsPage> createState() =>
      _HelperRequestsPageState();
}

class _HelperRequestsPageState extends State<HelperRequestsPage> {
  String selectedDistrict = 'हरदोई';
  late Future<List<Map<String, dynamic>>> jobsFuture;

  @override
  void initState() {
    super.initState();
    loadJobs();
  }

  void loadJobs() {
    jobsFuture = FirebaseService.fetchOpenJobs(
      district: selectedDistrict,
    );
  }

  void changeDistrict(String? value) {
    if (value == null) return;

    setState(() {
      selectedDistrict = value;
      loadJobs();
    });
  }

  void showJobDetails(Map<String, dynamic> job) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(job['title']?.toString() ?? 'काम का विवरण'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(job['description']?.toString() ?? ''),
              const SizedBox(height: 12),
              Text('जिला: ${job['district'] ?? ''}'),
              Text('क्षेत्र: ${job['locality'] ?? ''}'),
              Text('बजट: ₹${job['budget'] ?? ''}'),
              Text('समय: ${job['duration'] ?? ''}'),
              Text('तारीख: ${job['dateTime'] ?? ''}'),
            ],
          ),
        ),
                actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('बंद करें'),
          ),
          ElevatedButton(
            onPressed: () async {
              final jobId = job['id']?.toString() ?? '';

              if (jobId.isEmpty) return;

              try {
                await FirebaseService.acceptJob(jobId: jobId);

                if (!context.mounted) return;
                Navigator.pop(context);

                ScaffoldMessenger.of(this.context).showSnackBar(
                  const SnackBar(
                    content: Text('काम सफलतापूर्वक स्वीकार हो गया।'),
                  ),
                );

                setState(() {
                  jobsFuture = FirebaseService.fetchOpenJobs(
                    district: selectedDistrict,
                  );
                });
              } catch (e) {
                if (!context.mounted) return;

                ScaffoldMessenger.of(this.context).showSnackBar(
                  SnackBar(content: Text('काम स्वीकार नहीं हुआ: $e')),
                );
              }
            },
            child: const Text('काम स्वीकार करें'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('उपलब्ध काम'),
        actions: [
          IconButton(
            onPressed: () {
              setState(loadJobs);
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
  width: double.infinity,
  decoration: BoxDecoration(
    gradient: const LinearGradient(
      colors: [
        Color(0xFF9E263D),
        Color(0xFFE58AA5),
      ],
    ),
    borderRadius: BorderRadius.circular(18),
    boxShadow: [
      BoxShadow(
        color: Color(0xFF9E263D).withOpacity(0.22),
        blurRadius: 10,
        offset: Offset(0, 4),
      ),
    ],
  ),
  padding: const EdgeInsets.all(2),
  child: FilledButton.icon(
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const PartnerPlanPage(),
        ),
      );
    },
    icon: const Icon(
      Icons.workspace_premium,
      size: 26,
    ),
    label: const Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'मददगार सब्सक्रिप्शन प्लान',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 4),
        Text(
          '30 दिन मुफ्त • फिर ₹99/महीना',
          style: TextStyle(fontSize: 12),
        ),
      ],
    ),
    style: FilledButton.styleFrom(
      backgroundColor: const Color(0xFF9E263D),
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
  ),
),
const SizedBox(height: 14),
            

            DropdownButtonFormField<String>(
              value: selectedDistrict,
              decoration: const InputDecoration(
                labelText: 'अपना जिला चुनें',
              ),
              items: districts.map((district) {
                return DropdownMenuItem(
                  value: district,
                  child: Text(district),
                );
              }).toList(),
              onChanged: changeDistrict,
            ),
            const SizedBox(height: 16),
            Expanded(
              child: FutureBuilder<List<Map<String, dynamic>>>(
                future: jobsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState ==
                      ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (snapshot.hasError) {
                    return Center(
                      child: Text(
                        'काम लोड नहीं हो सके।\n${snapshot.error}',
                        textAlign: TextAlign.center,
                      ),
                    );
                  }

                  final jobs = snapshot.data ?? [];

                  if (jobs.isEmpty) {
                    return const Center(
                      child: Text(
                        'अभी इस जिले में कोई उपलब्ध काम नहीं है।',
                        textAlign: TextAlign.center,
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: jobs.length,
                    itemBuilder: (context, index) {
                      final job = jobs[index];

                      return Card(
                        color: Colors.white,
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: const CircleAvatar(
                            backgroundColor: paleRose,
                            child: Icon(
                              Icons.work_outline,
                              color: brand,
                            ),
                          ),
                          title: Text(
                            job['title']?.toString() ?? 'काम',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: ink,
                            ),
                          ),
                          subtitle: Text(
                            '${job['locality'] ?? ''}\n'
                            'बजट: ₹${job['budget'] ?? ''}',
                          ),
                          isThreeLine: true,
                          trailing: const Icon(
                            Icons.arrow_forward_ios,
                            size: 16,
                          ),
                          onTap: () => showJobDetails(job),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HelperListPage extends StatefulWidget {
  final String district;
  final String jobId;

  const HelperListPage({
    super.key,
    required this.district,
    required this.jobId,
  });

  @override
  State<HelperListPage> createState() => _HelperListPageState();
}

class _HelperListPageState extends State<HelperListPage> {
  late Future<List<Map<String, dynamic>>> helpersFuture;

  @override
  void initState() {
    super.initState();
    helpersFuture = FirebaseService.fetchHelpers(
      district: widget.district,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('उपलब्ध मददगार'),
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: helpersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('मददगारों की सूची नहीं खुली: ${snapshot.error}'),
            );
          }

          final helpers = snapshot.data ?? [];

          if (helpers.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'अभी इस जिले में कोई उपलब्ध मददगार नहीं है।',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: helpers.length,
            itemBuilder: (context, index) {
              final helper = helpers[index];

              return Card(
                color: Colors.white,
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: paleRose,
                    child: Icon(
                      Icons.person,
                      color: brand,
                    ),
                  ),
                  title: Text(
                    helper['name']?.toString() ?? 'मददगार',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: ink,
                    ),
                  ),
                  subtitle: Text(
                    '${helper['district'] ?? ''} • ${helper['locality'] ?? ''}',
                  ),
                  trailing: ElevatedButton(
  onPressed: () async {
    final helperUid = helper['uid']?.toString() ?? '';

    try {
      await FirebaseService.requestHelperForJob(
        jobId: widget.jobId,
        helperUid: helperUid,
      );

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('मददगार को रिक्वेस्ट भेज दी गई है।'),
        ),
      );
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('रिक्वेस्ट नहीं भेजी गई: $e')),
      );
    }
  },
  child: const Text('रिक्वेस्ट भेजें'),
),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class JobSubmittedPage extends StatelessWidget {
  final String jobId;

  const JobSubmittedPage({super.key, required this.jobId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('रिक्वेस्ट की स्थिति')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.check_circle_rounded,
                color: Colors.green,
                size: 76,
              ),
              const SizedBox(height: 18),
              const Text(
                'आपकी रिक्वेस्ट सफलतापूर्वक सेव हो गई!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: ink,
                ),
              ),
              const SizedBox(height: 12),
              const Text('आपकी रिक्वेस्ट ID:'),
              const SizedBox(height: 6),
              SelectableText(
                jobId,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: brand,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 25),
              FilledButton(
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                style: FilledButton.styleFrom(
                  backgroundColor: brand,
                  foregroundColor: Colors.white,
                ),
                child: const Text('होम पेज पर जाएँ'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class PartnerPlanPage extends StatelessWidget {
  const PartnerPlanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('पार्टनर सदस्यता'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Icon(
            Icons.workspace_premium,
            size: 70,
            color: brand,
          ),
          const SizedBox(height: 12),
          const Text(
            'Personal Help पार्टनर प्लान',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: ink,
            ),
          ),
          const SizedBox(height: 22),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Text(
                    '30 दिन मुफ्त ट्रायल',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: brand,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'इसके बाद',
                    style: TextStyle(color: Colors.black54),
                  ),
                  const Text(
                    '₹99 / महीना',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: ink,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          const ListTile(
            leading: Icon(Icons.check_circle, color: Colors.green),
            title: Text('30 दिन का मुफ्त ट्रायल'),
          ),
          const ListTile(
            leading: Icon(Icons.check_circle, color: Colors.green),
            title: Text('₹99 मासिक सदस्यता'),
          ),
          const ListTile(
            leading: Icon(Icons.check_circle, color: Colors.green),
            title: Text('सफल काम पर 10% कमीशन'),
          ),
          const ListTile(
            leading: Icon(Icons.check_circle, color: Colors.green),
            title: Text('काम देखना मुफ्त'),
          ),
          const SizedBox(height: 16),
          const Text(
            'ध्यान दें: सदस्यता और भुगतान सुविधा अभी शुरू नहीं हुई है। '
            'भुगतान चालू होने से पहले सभी नियम स्पष्ट दिखाए जाएँगे।',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.black54,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: null,
            child: const Text('भुगतान सुविधा जल्द शुरू होगी'),
          ),
        ],
      ),
    );
  }
}
