
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseService {
  static const String _databaseUrl =
      'https://personal-help-8002c-default-rtdb.asia-southeast1.firebasedatabase.app';

  static String? _idToken;
  static String? _uid;

  static String? get uid => _uid;

  static bool get isSignedIn =>
      _idToken != null && _uid != null;

  // Firebase login: existing login will be reused.
  static Future<void> signIn() async {
    User? user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      final credential =
          await FirebaseAuth.instance.signInAnonymously();
      user = credential.user;
    }

    if (user == null) {
      throw Exception('Firebase login नहीं हो पाया।');
    }

    _uid = user.uid;
    _idToken = await user.getIdToken();
  }

  static Future<void> ensureSignedIn() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      await signIn();
      return;
    }

    _uid = user.uid;
    _idToken = await user.getIdToken();

    if (_idToken == null) {
      throw Exception('Firebase login token नहीं मिला।');
    }
  }

  // Read the signed-in user's saved profile.
  static Future<Map<String, dynamic>?> getMyProfile() async {
    await ensureSignedIn();

    final url = Uri.parse(
      '$_databaseUrl/users/$_uid/profile.json?auth=$_idToken',
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('प्रोफाइल लोड नहीं हुई: ${response.body}');
    }

    final decoded = jsonDecode(response.body);

    if (decoded == null || decoded is! Map) {
      return null;
    }

    return Map<String, dynamic>.from(decoded);
  }

  // Save Customer / Helper Profile
  static Future<void> saveProfile({
    required String name,
    required String mobile,
    required String district,
    required String locality,
    required bool customer,
    required bool helper,
  }) async {
    await ensureSignedIn();

    final existingProfile = await getMyProfile();
    final now = DateTime.now().toUtc();

    final helperCreatedAt =
        existingProfile?['helperCreatedAt'] ??
        (helper ? now.toIso8601String() : null);

    final url = Uri.parse(
      '$_databaseUrl/users/$_uid/profile.json?auth=$_idToken',
    );

    final response = await http.put(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'uid': _uid,
        'name': name,
        'mobile': mobile,
        'district': district,
        'locality': locality,
        'customer': customer,
        'helper': helper,
        'createdAt': existingProfile?['createdAt'] ??
            now.toIso8601String(),
        'helperCreatedAt': helperCreatedAt,
        'subscriptionUntil':
            existingProfile?['subscriptionUntil'],
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('Profile save failed: ${response.body}');
    }

    final publicUrl = Uri.parse(
      '$_databaseUrl/publicHelpers/$_uid.json?auth=$_idToken',
    );

    if (helper) {
      final publicResponse = await http.put(
        publicUrl,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'uid': _uid,
          'name': name,
          'district': district,
          'locality': locality,
          'available': true,
          'updatedAt': DateTime.now().millisecondsSinceEpoch,
        }),
      );

      if (publicResponse.statusCode != 200) {
        throw Exception(
          'Helper profile save failed: ${publicResponse.body}',
        );
      }
    } else {
      final deleteResponse = await http.delete(publicUrl);

      if (deleteResponse.statusCode != 200) {
        throw Exception(
          'Helper profile update failed: ${deleteResponse.body}',
        );
      }
    }
  }



  // Post a New Job / Help Request
  static Future<String> createJob({
    required String title,
    required String description,
    required String district,
    required String locality,
    required String budget,
    required String duration,
    required String dateTime,
    required String preference,
    required bool isJob,
  }) async {
    await ensureSignedIn();

    final url = Uri.parse(
      '$_databaseUrl/jobs.json?auth=$_idToken',
    );

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'customerUid': _uid,
        'title': title,
        'description': description,
        'district': district,
        'locality': locality,
        'budget': budget,
        'duration': duration,
        'dateTime': dateTime,
        'helperPreference': preference,
        'isJob': isJob,
        'status': 'open',
        'createdAt': DateTime.now().toUtc().toIso8601String(),
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode != 200) {
      throw Exception('Job save failed: ${response.body}');
    }

    return data['name'].toString();
  }

  static Future<List<Map<String, dynamic>>> fetchOpenJobs({
    String? district,
  }) async {
    await ensureSignedIn();

    final url = Uri.parse(
      '$_databaseUrl/jobs.json?auth=$_idToken',
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('काम की लिस्ट नहीं खुली: ${response.body}');
    }

    final decoded = jsonDecode(response.body);

    if (decoded == null || decoded is! Map) {
      return [];
    }

    final jobs = <Map<String, dynamic>>[];

    decoded.forEach((key, value) {
      if (value is Map) {
        final job = Map<String, dynamic>.from(value);

        final isOpen = job['status'] == 'open';
final isRequestedForMe =
    job['status'] == 'requested' &&
    job['requestedHelperUid'] == _uid;

if ((isOpen || isRequestedForMe) &&
    (district == null ||
        district.isEmpty ||
        job['district'] == district)) {
  job['id'] = key.toString();
  jobs.add(job);
}
      }
    });

    jobs.sort((a, b) =>
        (b['createdAt'] ?? '').toString().compareTo(
              (a['createdAt'] ?? '').toString(),
            ));

    return jobs;
  }

  // Fetch Available Helpers
  static Future<List<Map<String, dynamic>>> fetchHelpers({
    required String district,
  }) async {
    await ensureSignedIn();

    final url = Uri.parse(
      '$_databaseUrl/publicHelpers.json?auth=$_idToken',
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception(
        'कामगारों की लिस्ट नहीं खुली: ${response.body}',
      );
    }

    final decoded = jsonDecode(response.body);

    if (decoded == null || decoded is! Map) {
      return [];
    }

    final helpers = <Map<String, dynamic>>[];

    decoded.forEach((key, value) {
      if (value is Map) {
        final helper = Map<String, dynamic>.from(value);
 helper['uid'] = key.toString();
        if (helper['available'] == true &&
            helper['district'] == district) {
          helpers.add(helper);
        }
      }
    });

    helpers.sort((a, b) =>
        (a['name'] ?? '').toString().compareTo(
              (b['name'] ?? '').toString(),
            ));

    return helpers;
  }
  // Send request to selected helper
  static Future<void> requestHelperForJob({
    required String jobId,
    required String helperUid,
  }) async {
    await ensureSignedIn();

    if (helperUid.isEmpty) {
      throw Exception('मददगार की पहचान नहीं मिली।');
    }

    final url = Uri.parse(
      '$_databaseUrl/jobs/$jobId.json?auth=$_idToken',
    );

    final response = await http.patch(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'status': 'requested',
        'requestedHelperUid': helperUid,
        'requestedAt': DateTime.now().toUtc().toIso8601String(),
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('रिक्वेस्ट नहीं भेजी गई: ${response.body}');
    }
  }
  
  // Accept a Job safely
  static Future<void> acceptJob({
    required String jobId,
  }) async {
    await ensureSignedIn();

    if (jobId.trim().isEmpty) {
      throw Exception('काम की पहचान नहीं मिली।');
    }

    final profile = await getMyProfile();

if (profile == null || profile['helper'] != true) {
  throw Exception('काम स्वीकार करने के लिए मददगार प्रोफाइल जरूरी है।');
}

final startText = profile['helperCreatedAt']?.toString() ??
    profile['createdAt']?.toString() ?? '';

final trialStart = DateTime.tryParse(startText)?.toUtc();

if (trialStart == null) {
  throw Exception('ट्रायल की तारीख नहीं मिली। कृपया सहायता से संपर्क करें।');
}

final now = DateTime.now().toUtc();
final trialEnd = trialStart.add(const Duration(days: 30));

final subscriptionEnd = DateTime.tryParse(
  profile['subscriptionUntil']?.toString() ?? '',
)?.toUtc();

if (!now.isBefore(trialEnd) &&
    (subscriptionEnd == null || !now.isBefore(subscriptionEnd))) {
  throw Exception(
    'आपके 30 दिन के मुफ्त ट्रायल पूरे हो गए हैं। काम स्वीकार करने के लिए ₹99/महीना सब्सक्रिप्शन जरूरी है।',
  );
}

    final url = Uri.parse(
      '$_databaseUrl/jobs/$jobId.json?auth=$_idToken',
    );

    final readResponse = await http.get(
      url,
      headers: {'X-Firebase-ETag': 'true'},
    );

    if (readResponse.statusCode != 200) {
      throw Exception('काम की जानकारी नहीं मिली।');
    }

    final decoded = jsonDecode(readResponse.body);

    if (decoded is! Map) {
      throw Exception('यह काम अब उपलब्ध नहीं है।');
    }

    final job = Map<String, dynamic>.from(decoded);
    final status = job['status']?.toString() ?? '';
    final requestedHelperUid =
        job['requestedHelperUid']?.toString() ?? '';

    if (status == 'requested' && requestedHelperUid != _uid) {
      throw Exception('यह रिक्वेस्ट किसी दूसरे मददगार को भेजी गई है।');
    }

    if (status != 'open' && status != 'requested') {
      throw Exception('यह काम पहले ही स्वीकार हो चुका है।');
    }

    final etag = readResponse.headers['etag'];

    if (etag == null || etag.isEmpty) {
      throw Exception('सुरक्षित बुकिंग जाँच नहीं हो पाई।');
    }

    job['status'] = 'accepted';
    job['helperUid'] = _uid;
    job['acceptedAt'] =
        DateTime.now().toUtc().toIso8601String();
    job['commissionRatePercent'] = 10;
    job['commissionStatus'] = 'pending';

    final response = await http.put(
      url,
      headers: {
        'Content-Type': 'application/json',
        'if-match': etag,
      },
      body: jsonEncode(job),
    );

    if (response.statusCode == 412) {
      throw Exception('यह काम किसी दूसरे मददगार ने पहले स्वीकार कर लिया।');
    }

    if (response.statusCode != 200) {
      throw Exception('काम स्वीकार नहीं हुआ: ${response.body}');
    }
  }

}
