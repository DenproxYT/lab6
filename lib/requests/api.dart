import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/cat_photo.dart';

Future<List<CatPhoto>> fetchCatPhotos() async {
  try {
    final response = await http.get(
      Uri.parse('https://api.thecatapi.com/v1/images/search?category_ids=1&limit=50'),
    ).timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      
      final List<CatPhoto> cats = [];
      for (final item in jsonList) {
        if (item is Map<String, dynamic>) {
          try {
            final cat = CatPhoto.fromJson(item);
            if (_isAllowedUrl(cat.url)) {
              cats.add(cat);
              if (cats.length >= 20) break;
            }
          } catch (e) {
            print('Ошибка создания CatPhoto: $e');
          }
        }
      }
      
      if (cats.isNotEmpty) {
        print('Успешно загружено ${cats.length} котиков с разрешенными ссылками');
         print('\n📥 Все полученные ссылки:');
      for (int i = 0; i < jsonList.length; i++) {
        final item = jsonList[i];
        if (item is Map<String, dynamic> && item.containsKey('url')) {
          final url = item['url'] as String;
          print('[$i] $url');
        }
      }
        return cats;
      } else {
        throw Exception('Не удалось найти котиков с разрешенными типами ссылок');
      }
    } else {
      throw Exception('Ошибка сервера: ${response.statusCode}');
    }
  } catch (e) {
    print('Ошибка при загрузке котиков: $e');
    rethrow;
  }
}

bool _isAllowedUrl(String url) {
  return url.contains('tumblr.com') || 
         url.contains('media.tumblr'); 

}

