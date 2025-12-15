import 'package:bloc_course/ui/views/home_post_infinite_scroll_list_lazily_load/bloc/posts_bloc.dart';
import 'package:bloc_course/ui/views/home_post_infinite_scroll_list_lazily_load/widgets/loading_widget.dart';
import 'package:bloc_course/ui/views/home_post_infinite_scroll_list_lazily_load/widgets/post_list_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostPage extends StatefulWidget {
  const PostPage({super.key});

  @override
  State<PostPage> createState() => _PostPageState();
}

class _PostPageState extends State<PostPage> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    if (currentScroll >= (maxScroll * 0.9)) {
      context.read<PostsBloc>().add(GetPostsEvent());
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Posts"),
          centerTitle: true,
        ),
        body: BlocBuilder<PostsBloc, PostsState>(
          builder: (context, state) {
            switch (state.status) {
              case PostStatus.loading:
                return LoadingWidget();
              case PostStatus.success:
                if (state.posts.isEmpty) {
                  return Center(
                    child: Text("No Posts"),
                  );
                } else {
                  return ListView.builder(
                    controller: _scrollController,
                    itemCount: state.hasReachedMax
                        ? state.posts.length
                        : state.posts.length + 1,
                    itemBuilder: (context, index) {
                      return index >= state.posts.length
                          ? const LoadingWidget()
                          : PostListItem(post: state.posts[index]);
                    },
                  );
                }
              case PostStatus.error:
                return Center(
                  child: Text(state.errorMessage),
                );
            }
          },
        ),
      ),
    );
  }
}
