
import 'dart:convert';
import 'package:http/http.dart' as http;

class FirebaseService {
  static const String _apiKey =
      'AIzaSyDwk31RYKWycxuTfAEwXNi9Jf1KhwlywdE';

  static const String _databaseUrl =
      'https://personal-help-8002c-default-rtdb.asia-southeast1.firebasedatabase.app';

  static String? _idToken;
  static String? _uid;

  static String? get uid => _uid;

  static bool get isSignedIn =>
      _idToken != null && _uid != null;

  // Firebase Anonymous Login
  static Future<void> signIn() async {
    final url = Uri.parse(
      'https://identitytoolkit.googleapis.com/v1/'
      'accounts:signUp?key=$_apiKey',
    );

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'returnSecureToken': true}),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode != 200) {
      throw Exception(
        data['error']?['message'] ?? 'Firebase Login Failed',
      );
    }

    _idToken = data['idToken'];
    _uid = data['localId'];
  }

  // Check Login
  static Future<void> ensureSignedIn() async {
    if (!isSignedIn) {
      await signIn();
    }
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
        'createdAt': DateTime.now().toUtc().toIso8601String(),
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
        throw Exception('Helper profile save failed: ${publicResponse.body}');
      }
    } else {
      await http.delete(publicUrl);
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

    return data['name'];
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

        if (job['status'] == 'open' &&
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
      throw Exception('कामगारों की लिस्ट नहीं खुली: ${response.body}');
    }

    final decoded = jsonDecode(response.body);

    if (decoded == null || decoded is! Map) {
      return [];
    }

    final helpers = <Map<String, dynamic>>[];

    decoded.forEach((key, value) {
      if (value is Map) {
        final helper = Map<String, dynamic>.from(value);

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
    static Future<void> acceptJob({
    required String jobId,
  }) async {
    await ensureSignedIn();

    final url = Uri.parse(
      '$_databaseUrl/jobs/$jobId.json?auth=$_idToken',
    );

    final response = await http.patch(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'status': 'accepted',
        'helperUid': _uid,
        'acceptedAt': DateTime.now().toUtc().toIso8601String(),
      }),
    );

    if (response.statusCode != 200) {
      throw Exception(
        'काम स्वीकार नहीं हुआ: ${response.body}',
      );
    }
  }
}

