import 'package:flutter/material.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    this.avatarImage,
    required this.name,
    required this.post,
    required this.description,
  });

  final String? avatarImage;
  final String name;
  final String post;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.grey[300],
            backgroundImage: avatarImage != null && avatarImage!.isNotEmpty
                ? AssetImage(avatarImage!)
                : null,
            child: avatarImage == null || avatarImage!.isEmpty
                ? const Icon(Icons.person, color: Colors.grey)
                : null,
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                'Post: $post',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.black,
                ),
              ),
              Text(
                description,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
          const Spacer(),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
