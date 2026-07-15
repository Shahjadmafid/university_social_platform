import 'package:flutter/material.dart';

import '../models/post_model.dart';
import '../services/like_service.dart';

class PostCard extends StatelessWidget {
  final PostModel post;

  const PostCard({
    super.key,
    required this.post,
  });

  @override
  Widget build(BuildContext context) {
    final LikeService likeService = LikeService();

    final bool isLiked =
        likeService.isLiked(post.likedBy);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            //==============================
            // User Header
            //==============================

            Row(
              children: [

                CircleAvatar(
                  radius: 22,
                  backgroundImage:
                      post.profileImage.isNotEmpty
                          ? NetworkImage(
                              post.profileImage,
                            )
                          : null,
                  child:
                      post.profileImage.isEmpty
                          ? const Icon(Icons.person)
                          : null,
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [

                      Row(
                        children: [

                          Text(
                            post.fullName,
                            style:
                                const TextStyle(
                              fontSize: 16,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          if (post.isVerified)

                            const Padding(
                              padding:
                                  EdgeInsets.only(
                                      left: 5),
                              child: Icon(
                                Icons.verified,
                                color:
                                    Colors.blue,
                                size: 18,
                              ),
                            ),
                        ],
                      ),

                      const SizedBox(height: 2),

                      Text(
                        "${post.department} • Batch ${post.batch}",
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                        ),
                      ),

                      const SizedBox(height: 2),

                      const Text(
                        "Just now",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),

                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.more_horiz,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            //==============================
            // Post Text
            //==============================

            Text(
              post.postText,
              style: const TextStyle(
                fontSize: 16,
              ),
            ),

            if (post.imageUrl.isNotEmpty) ...[
              const SizedBox(height: 15),

              ClipRRect(
                borderRadius:
                    BorderRadius.circular(10),
                child: Image.network(
                  post.imageUrl,
                ),
              ),
            ],

            const SizedBox(height: 15),

            //==============================
            // Counts
            //==============================

            Row(
              children: [

                Text(
                  "${post.likeCount} Likes",
                ),

                const Spacer(),

                Text(
                  "${post.commentCount} Comments",
                ),

                const SizedBox(width: 15),

                Text(
                  "${post.shareCount} Shares",
                ),
              ],
            ),

            const Divider(height: 25),

            //==============================
            // Buttons
            //==============================

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceAround,
              children: [

                TextButton.icon(
                  onPressed: () async {
                    await likeService
                        .toggleLike(post.id);
                  },
                  icon: Icon(
                    isLiked
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: isLiked
                        ? Colors.red
                        : null,
                  ),
                  label: Text(
                    "Like",
                    style: TextStyle(
                      color: isLiked
                          ? Colors.red
                          : null,
                    ),
                  ),
                ),

                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.mode_comment_outlined,
                  ),
                  label: const Text(
                    "Comment",
                  ),
                ),

                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.share_outlined,
                  ),
                  label: const Text(
                    "Share",
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}