import 'package:flutter/material.dart';
import 'package:taguinod_mobprog/constants.dart';
import 'package:taguinod_mobprog/widgets/action_buttons.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.date,
    required this.postContent,
    required this.avatarImage,
    required this.image,
    required this.initialLikes,
    required this.commentCount,
  });

  final String userName;
  final String date;
  final String postContent;
  final String? avatarImage;
  final String? image;
  final int initialLikes;
  final int commentCount;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _likes;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likes = widget.initialLikes;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likes += _isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        title: Text(widget.userName),
      ),
      body: ListView(
        children: [
          if (widget.image != null && widget.image!.isNotEmpty)
            Image.asset(
              widget.image!,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 220,
                color: Colors.grey[300],
                child: const Icon(Icons.broken_image, size: 40),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.grey[300],
                  backgroundImage: widget.avatarImage != null &&
                          widget.avatarImage!.isNotEmpty
                      ? AssetImage(widget.avatarImage!)
                      : null,
                  child: widget.avatarImage == null ||
                          widget.avatarImage!.isEmpty
                      ? const Icon(Icons.person, color: Colors.grey)
                      : null,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.userName,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text(widget.date,
                          style: TextStyle(color: Colors.grey[600])),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),
          ),
          if (widget.postContent.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(widget.postContent),
            ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const Icon(Icons.thumb_up, color: fbPrimary, size: 18),
                const SizedBox(width: 6),
                Text('$_likes'),
              ],
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                LikeButtonWidget(
                  isLiked: _isLiked,
                  likeCount: 0,
                  onTap: _toggleLike,
                ),
                CommentButtonWidget(
                  commentCount: widget.commentCount,
                  onTap: () {},
                ),
                ShareButtonWidget(onTap: () {}),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
