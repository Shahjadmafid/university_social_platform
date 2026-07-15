import 'package:flutter/material.dart';

import '../models/post_model.dart';
import '../services/feed_service.dart';
import '../widgets/create_post_card.dart';
import '../widgets/empty_feed.dart';
import '../widgets/loading_feed.dart';
import '../widgets/post_card.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final FeedService _feedService = FeedService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("University Social"),
        centerTitle: true,
        actions: const [
          Icon(Icons.search),
          SizedBox(width: 15),
          Icon(Icons.notifications_none),
          SizedBox(width: 15),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const CreatePostCard(),
            const SizedBox(height: 16),

            Expanded(
              child: StreamBuilder<List<PostModel>>(
                stream: _feedService.getPosts(),
                builder: (context, snapshot) {
                  // Loading
                  if (snapshot.connectionState ==
                      ConnectionState.waiting) {
                    return const LoadingFeed();
                  }

                  // Error
                  if (snapshot.hasError) {
                    return Center(
                      child: Text(
                        "Error: ${snapshot.error}",
                      ),
                    );
                  }

                  // Empty Feed
                  if (!snapshot.hasData ||
                      snapshot.data!.isEmpty) {
                    return const EmptyFeed();
                  }

                  final posts = snapshot.data!;

                  // Feed
                  return ListView.builder(
                    itemCount: posts.length,
                    itemBuilder: (context, index) {
                      return PostCard(
                        post: posts[index],
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}