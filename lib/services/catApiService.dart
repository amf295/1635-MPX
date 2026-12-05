import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/CatModel.dart';

/// Top-level so compute() can run it in a background isolate.
List<CatModel> parseBreeds(String body) {
  final list = (jsonDecode(body) as List).cast<Map<String, dynamic>>();
  return list.map(CatModel.fromJson).toList();
}

class CatApiService {
  final http.Client _client;
  static const _base = 'https://api.thecatapi.com/v1';
  static const _apiKey = String.fromEnvironment('CAT_API_KEY');

  CatApiService(this._client);

  Future<List<CatModel>> getBreeds() async {
    final r = await _client.get(
      Uri.parse('$_base/breeds'),
      headers: {'x-api-key': _apiKey},
    );
    if (r.statusCode != 200) {
      throw Exception('Breeds ${r.statusCode}');
    }
    return compute(parseBreeds, r.body);
  }
}