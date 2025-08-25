import 'package:flutter/material.dart';

import '../../domain/entities/post_entity.dart';
import '../pages/post_details_page.dart';

class PostItem extends StatelessWidget {
  final PostEntity post;
  final bool expanded;
  final VoidCallback onToggleExpanded;

  const PostItem({
    super.key,
    required this.post,
    required this.expanded,
    required this.onToggleExpanded,
  });

  String _truncate(String text, int limit) {
    if (text.length <= limit) return text;
    return '${text.substring(0, limit)}...';
  }

  @override
  Widget build(BuildContext context) {
    final bodyText = expanded ? post.body : _truncate(post.body, 120);

    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => PostDetailsPage(postId: post.id)),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Título do post
              Text(
                post.title.replaceAll('\n', ' '),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 12),

              // Corpo do post
              Text(
                bodyText.replaceAll('\n', ' '),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[800],
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 8),

              // Botão "Ver mais" / "Ver menos"
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: onToggleExpanded,
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    foregroundColor: Theme.of(context).colorScheme.primary,
                  ),
                  child: Text(expanded ? 'Ver menos' : 'Ver mais'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
