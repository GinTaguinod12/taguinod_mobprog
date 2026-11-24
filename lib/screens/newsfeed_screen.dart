import 'package:flutter/material.dart';
import 'package:taguinod_mobprog/widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: ListView(
          children: [

            NewsfeedCard(
              userName: 'Ahri',
              avatarimage:
                  'assets/images/ahri.jpg',
              date: '2 hours ago',
              postContent: 'Fire in the hole! #LeagueOfLegends',
              image: 'assets/images/kda.png',
              numOfLikes: 10,
              numOfComments: 5,
            ),

            NewsfeedCard(
              userName: 'Akali',
              avatarimage:
                  'assets/images/akali.jpg',
              date: 'December 1, 2023',
              postContent:
                  'Been a minute, but its like we never left. #LeagueOfLegends',
              image: 'assets/images/akalipost.jpg',
              numOfLikes: 3000,
              numOfComments: 120,
            ),
          ],
        ),
      ),
    );
  }
}