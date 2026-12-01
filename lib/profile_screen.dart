
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

const Color adorDarkGreen = Color(0xFF003D30);
const Color adorMainGreen = Color(0xFF00A878);
const Color adorLightGreen = Color(0xFFE8F7F0);

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  File? _photoFile;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _loadSavedPhoto();
  }

  Future<void> _loadSavedPhoto() async {
    final prefs = await SharedPreferences.getInstance();
    final path = prefs.getString('ador_profile_photo');

    if (path != null && await File(path).exists()) {
      if (!mounted) return;
      setState(() {
        _photoFile = File(path);
      });
    }
  }

  Future<void> _changePhoto() async {
    try {
      final picker = ImagePicker();

      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1000,
      );

      if (image == null) return;

      setState(() => _loading = true);

      final directory = await getApplicationDocumentsDirectory();
      final path = '${directory.path}/ador_profile_photo.jpg';

      await File(image.path).copy(path);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('ador_profile_photo', path);

      if (!mounted) return;

      setState(() {
        _photoFile = File(path);
        _loading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile photo updated successfully!'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      setState(() => _loading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Photo update failed: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8F6),
      appBar: AppBar(
        backgroundColor: adorDarkGreen,
        foregroundColor: Colors.white,
        title: const Text(
          'My Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              children: [
                GestureDetector(
                  onTap: _loading ? null : _changePhoto,
                  child: Stack(
                    children: [
                      CircleAvatar(
                        radius: 48,
                        backgroundColor: adorLightGreen,
                        backgroundImage: _photoFile != null
                            ? FileImage(_photoFile!)
                            : null,
                        child: _loading
                            ? const CircularProgressIndicator(
                                color: adorMainGreen,
                              )
                            : _photoFile == null
                                ? const Icon(
                                    Icons.person,
                                    size: 55,
                                    color: adorMainGreen,
                                  )
                                : null,
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          padding: const EdgeInsets.all(7),
                          decoration: const BoxDecoration(
                            color: adorMainGreen,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.camera_alt,
                            size: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Tap photo to change',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Ador User',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: adorDarkGreen,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'ID: 10000001',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 8),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.verified,
                        color: adorMainGreen, size: 18),
                    SizedBox(width: 5),
                    Text('Verified'),
                    SizedBox(width: 12),
                    Icon(Icons.workspace_premium,
                        color: Colors.orange, size: 18),
                    SizedBox(width: 5),
                    Text('VIP'),
                  ],
                ),
                const Divider(height: 30),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _StatItem(title: 'Following', value: '0'),
                    _StatItem(title: 'Followers', value: '0'),
                    _StatItem(title: 'Visitors', value: '0'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: adorDarkGreen,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Row(
              children: [
                Icon(Icons.workspace_premium,
                    color: Colors.amber, size: 38),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ADOR VIP',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Unlock exclusive benefits',
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios,
                    color: Colors.white, size: 18),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _sectionTitle('My Wallet'),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _WalletItem(
                  icon: Icons.monetization_on,
                  title: 'Coins',
                  value: '0',
                ),
                _WalletItem(
                  icon: Icons.account_balance_wallet,
                  title: 'Earnings',
                  value: '0',
                ),
                _WalletItem(
                  icon: Icons.card_giftcard,
                  title: 'Rewards',
                  value: '0',
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _sectionTitle('My Services'),
          const _MenuItem(icon: Icons.people, title: 'My Family'),
          const _MenuItem(icon: Icons.shopping_bag, title: 'Item Bag'),
          const _MenuItem(icon: Icons.favorite, title: 'CP'),
          const _MenuItem(icon: Icons.mic, title: 'My Room'),
          const _MenuItem(icon: Icons.star, title: 'My Level'),
          const _MenuItem(icon: Icons.card_giftcard, title: 'Reward Center'),
          const _MenuItem(icon: Icons.history, title: 'Visit History'),
          const _MenuItem(icon: Icons.settings, title: 'Settings'),
        ],
      ),
    );
  }
}

Widget _sectionTitle(String title) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: adorDarkGreen,
      ),
    ),
  );
}

class _StatItem extends StatelessWidget {
  final String title;
  final String value;

  const _StatItem({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: adorDarkGreen,
          ),
        ),
        const SizedBox(height: 4),
        Text(title, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}

class _WalletItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _WalletItem({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: adorMainGreen, size: 28),
        const SizedBox(height: 7),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(title, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;

  const _MenuItem({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: adorMainGreen),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 15),
        onTap: () {},
      ),
    );
  }
}
