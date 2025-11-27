import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/amiibo.dart';

class ApiService {
  static const String baseUrl = "https://www.amiiboapi.com/api/amiibo";

  static Future<List<Amiibo>> getAllAmiibo() async {
    final res = await http.get(Uri.parse(baseUrl));
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body)['amiibo'];
      return List<Amiibo>.from(data.map((x) => Amiibo.fromJson(x)));
    }
    throw Exception("Gagal memuat data");
  }
}