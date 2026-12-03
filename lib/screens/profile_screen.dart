import 'package:flutter/material.dart';
import 'package:taguinod_mobprog/constants.dart';
import 'package:taguinod_mobprog/widgets/custom_button.dart';
import 'package:taguinod_mobprog/widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  static const String profileName = 'Ginziel Taguinod';

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const List<String> _photoPaths = [
    'assets/images/ahri.jpg',
    'assets/images/akali.jpg',
    'assets/images/akalipost.jpg',
    'assets/images/kaisa.png',
    'assets/images/kaisapost.png',
    'assets/images/piltover.png',
  ];

  int _selectedTab = 0;
  int _followers = 1000;
  static const int _following = 1;
  bool _isFollowing = false;

  void _toggleFollow() {
    setState(() {
      _isFollowing = !_isFollowing;
      _followers += _isFollowing ? 1 : -1;
    });
  }

  void _showMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Messaging is coming soon.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: appBackgroundColor,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          _buildProfileHeader(),
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: Row(
              children: [
                Expanded(
                  child: CustomButton(
                    label: _isFollowing ? 'Following' : 'Follow',
                    icon: _isFollowing ? Icons.check : Icons.person_add_alt_1,
                    filled: !_isFollowing,
                    onPressed: _toggleFollow,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: CustomButton(
                    label: 'Message',
                    icon: Icons.message_outlined,
                    onPressed: _showMessage,
                  ),
                ),
              ],
            ),
          ),
          _buildTabs(),
          _buildTabContent(),
        ],
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 178,
            child: Stack(
              clipBehavior: Clip.none,
              fit: StackFit.expand,
              children: [
                Image.asset(
                  'assets/images/piltover.png',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Container(color: appBackgroundColor),
                ),
                Positioned(
                  left: 16,
                  bottom: -34,
                  child: Container(
                    padding: const EdgeInsets.all(3),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const CircleAvatar(
                      radius: 43,
                      backgroundColor: Color(0xFFE3E5EA),
                      backgroundImage: AssetImage('assets/images/kaisa.png'),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 38),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ProfileScreen.profileName,
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$_followers followers  ·  $_following following',
                  style: TextStyle(color: Colors.grey[700], fontSize: 13),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    const tabs = ['Posts', 'About', 'Photos'];
    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(top: 8),
      child: Row(
        children: List.generate(tabs.length, (index) {
          final selected = _selectedTab == index;
          return Expanded(
            child: InkWell(
              onTap: () => setState(() => _selectedTab = index),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: selected ? fbPrimary : Colors.transparent,
                      width: 3,
                    ),
                  ),
                ),
                child: Center(
                  child: Text(
                    tabs[index],
                    style: TextStyle(
                      color: selected ? fbPrimary : Colors.grey[700],
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_selectedTab) {
      case 1:
        return Container(
          color: Colors.white,
          margin: const EdgeInsets.only(top: 8),
          padding: const EdgeInsets.all(16),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('About', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              SizedBox(height: 12),
              _AboutRow(icon: Icons.person_outline, text: 'KDA Social member'),
              SizedBox(height: 8),
              _AboutRow(icon: Icons.location_on_outlined, text: 'Piltover'),
            ],
          ),
        );
      case 2:
        return Container(
          color: Colors.white,
          margin: const EdgeInsets.only(top: 8),
          padding: const EdgeInsets.all(8),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _photoPaths.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 4,
              mainAxisSpacing: 4,
            ),
            itemBuilder: (context, index) => Image.asset(
              _photoPaths[index],
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  Container(color: Colors.grey[300]),
            ),
          ),
        );
      default:
        return Padding(
          padding: const EdgeInsets.only(top: 8),
          child: PostCard(
            userName: ProfileScreen.profileName,
            avatarimage: 'assets/images/kaisa.png',
            date: 'November 20, 2026',
            postContent: 'Enjoying the view from Piltover.',
            image: 'assets/images/piltover.png',
            numOfLikes: 12,
            numOfComments: 3,
          ),
        );
    }
  }
}

class _AboutRow extends StatelessWidget {
  const _AboutRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey[700], size: 20),
        const SizedBox(width: 10),
        Text(text),
      ],
    );
  }
}
