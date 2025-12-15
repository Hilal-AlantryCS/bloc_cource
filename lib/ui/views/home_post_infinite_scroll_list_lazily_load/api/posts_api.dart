import 'dart:convert';

import 'package:bloc_course/ui/views/home_post_infinite_scroll_list_lazily_load/models/post_model.dart';
import 'package:http/http.dart' as http;

class PostsApi {
  static Future<List<PostModel>> getPosts(
      [int startIndex = 0, int limit = 20]) async {
    try {
      String url =
          "https://jsonplaceholder.typicode.com/posts?_start=$startIndex&_limit=$limit";

      var response = await http.get(Uri.parse(url));

      List<PostModel> posts = (json.decode(response.body))
          .map<PostModel>((jsonPost) => PostModel.fromJson(jsonPost))
          .toList();

      return posts;
    } catch (e) {
      rethrow;
    }
  }
}
