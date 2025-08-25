import 'package:flutter/material.dart';

import '../../domain/entities/post_entity.dart';

class PostDetailsContent extends StatelessWidget {
  final PostEntity post;

  const PostDetailsContent({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Título do post
          Text(
            post.title.replaceAll('\n', ' '),
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          // Corpo do post
          Text(
            post.body.replaceAll('\n', ' '),
            style: const TextStyle(
              fontSize: 16,
              height: 1.5, // melhora legibilidade
            ),
            textAlign: TextAlign.justify,
          ),
          const SizedBox(height: 24),

          // Autor
          Row(
            children: [
              Icon(
                Icons.person,
                size: 20,
                color: ThemeData.light().primaryColor,
              ),
              const SizedBox(width: 8),
              Text(
                'Autor: Não identificado',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade700,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
