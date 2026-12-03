import 'package:flutter/material.dart';
import 'package:taguinod_mobprog/widgets/custom_info.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key, this.standalone = false});

  final bool standalone;

  @override
  Widget build(BuildContext context) {
    final content = ListView.builder(
      itemCount: 1,
      itemBuilder: (context, index) {
        return const CustomInfo(
          avatarImage: 'assets/images/kaisa.png',
          name: 'Kaisa',
          post: 'This is Called Dance.',
          description: 'Kaisa liked your post.',
        );
      },
    );

    if (!standalone) return content;
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: content,
    );
  }
}
