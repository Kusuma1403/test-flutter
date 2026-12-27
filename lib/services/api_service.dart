import 'dart:convert';
import 'package:http/http.dart' as http;

const baseUrl = 'http://10.0.2.2:8080';
const headers = {'X-API-KEY': 'latihan123'};
const jsonHeaders = {...headers, 'Content-Type': 'application/json'};
const batas = Duration(seconds: 5);

Future<List<dynamic>> ambilKlien() async {
  final res = await http
      .get(Uri.parse('$baseUrl/klien'), headers: headers)
      .timeout(const Duration(seconds: 5));
  if (res.statusCode != 200) {
    throw Exception('Kode ${res.statusCode}');
  }
  return jsonDecode(res.body)['data'];
}

void cek(http.Response res, int harapan) {
  if (res.statusCode != harapan) throw Exception('Kode ${res.statusCode}');
}

Future<void> tambahKlien(String nama) async {
  final res = await http.post(Uri.parse('$baseUrl/klien'),
      headers: jsonHeaders, body: jsonEncode({'nama': nama})).timeout(batas);
  cek(res, 201);
}

Future<void> ubahKlien(String id, String nama) async {
  final res = await http.put(Uri.parse('$baseUrl/klien/$id'),
      headers: jsonHeaders, body: jsonEncode({'nama': nama})).timeout(batas);
  cek(res, 200);
}

Future<void> hapusKlien(String id) async {
  final res = await http.delete(Uri.parse('$baseUrl/klien/$id'),
      headers: jsonHeaders)
      .timeout(batas);
  cek(res, 200);
}
