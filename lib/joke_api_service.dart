import 'dart:convert' as convert;
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:khalid_api/api_model.dart';

class JokeApiService {
  Future<Joke?> getJoke() async {
    var url = Uri.parse('https://official-joke-api.appspot.com/random_joke');
    http.Response response = await http.get(url);
    if (response.statusCode == 200) {
      return Joke.fromJson(jsonDecode(response.body));
    } else {
      print('Request failed with status: ${response.statusCode}.');
      return throw Exception('فشل تحميل النكتة ${response.statusCode}');
      ;
    }
  }
}
