import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:http/http.dart' as http;

import '../models/lesson.dart';

// Sonucun yanında verinin nereden geldiğini de taşırız
class LessonResult {
  final List<Lesson> lessons;
  final bool fromInternet;

  const LessonResult(this.lessons, this.fromInternet);
}

class LessonService {
  // GitHub'a yükledikten sonra kendi kullanıcı adın ve repo adınla aynı olmalı.
  // Dosya GitHub'da henüz yoksa uygulama otomatik olarak yerel dosyayı kullanır.
  static const String url =
      'https://raw.githubusercontent.com/niluferg1212/huzur_randevu/main/assets/data/lessons.json';

  static Future<LessonResult> fetchLessons() async {
    // 1) Önce HTTP GET ile internetten dene
    try {
      final response =
          await http.get(Uri.parse(url)).timeout(const Duration(seconds: 8));
      if (response.statusCode == 200) {
        // Türkçe karakterler bozulmasın diye bodyBytes'ı utf8 ile çözüyoruz
        final body = utf8.decode(response.bodyBytes);
        return LessonResult(_parse(body), true);
      }
    } catch (_) {
      // internet yok, zaman aşımı ya da bozuk veri: yedeğe geç
    }

    // 2) Olmadıysa assets içindeki yerel dosyayı oku
    final text = await rootBundle.loadString('assets/data/lessons.json');
    return LessonResult(_parse(text), false);
  }

  static List<Lesson> _parse(String body) {
    final List<dynamic> data = jsonDecode(body) as List<dynamic>;
    return data
        .map((item) => Lesson.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
