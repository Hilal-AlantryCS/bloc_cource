import 'package:bloc_course/ui/views/home_post_infinite_scroll_list_lazily_load/models/post_model.dart';
import 'package:flutter/material.dart';

class PostListItem extends StatelessWidget {
  final PostModel post;
  const PostListItem({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(8),
      child: ListTile(
        leading: Text(post.id.toString()),
        title: Text(post.title),
        isThreeLine: true,
        subtitle: Text(post.body),
      ),
    );
  }
}
