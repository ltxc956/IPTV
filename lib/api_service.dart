import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl;
  final String username;
  final String password;

  ApiService({
    required this.baseUrl,
    required this.username,
    required this.password,
  });

  Future<dynamic> _get(String action, {String categoryId = ''}) async {
    final url = '$baseUrl/player_api.php?username=$username&password=$password&action=$action&category_id=$categoryId';
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load data from API');
    }
  }

  Future<List<dynamic>> getLiveStreamCategories() async {
    final data = await _get('get_live_categories');
    return data as List<dynamic>;
  }

  Future<List<dynamic>> getVodCategories() async {
    final data = await _get('get_vod_categories');
    return data as List<dynamic>;
  }

  Future<List<dynamic>> getSeriesCategories() async {
    final data = await _get('get_series_categories');
    return data as List<dynamic>;
  }


  Future<List<dynamic>> getLiveStreams({String categoryId = ''}) async {
    final data = await _get('get_live_streams', categoryId: categoryId);
    return data as List<dynamic>;
  }

  Future<List<dynamic>> getVodStreams({String categoryId = ''}) async {
    final data = await _get('get_vod_streams', categoryId: categoryId);
    return data as List<dynamic>;
  }

  Future<List<dynamic>> getSeries({String categoryId = ''}) async {
    final data = await _get('get_series', categoryId: categoryId);
    return data as List<dynamic>;
  }
}
