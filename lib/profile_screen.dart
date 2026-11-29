
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const Color darkGreen = Color(0xFF003D30);
  static const Color mainGreen = Color(0xFF00A878);
  static const Color lightGreen = Color(0xFFE8F7F0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8F6),
      appBar: AppBar(
        backgroundColor: darkGreen,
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
                const CircleAvatar(
                  radius: 48,
                  backgroundColor: lightGreen,
                  child: Icon(
                    Icons.person,
                    size: 55,
                    color: mainGreen,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Ador User',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: darkGreen,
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
                    Icon(Icons.verified, color: mainGreen, size: 18),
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
              color: darkGreen,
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
          _MenuItem(icon: Icons.people, title: 'My Family'),
          _MenuItem(icon: Icons.shopping_bag, title: 'Item Bag'),
          _MenuItem(icon: Icons.favorite, title: 'CP'),
          _MenuItem(icon: Icons.mic, title: 'My Room'),
          _MenuItem(icon: Icons.star, title: 'My Level'),
          _MenuItem(icon: Icons.card_giftcard, title: 'Reward Center'),
          _MenuItem(icon: Icons.history, title: 'Visit History'),
          _MenuItem(icon: Icons.settings, title: 'Settings'),
        ],
      ),
    );
  }

  static Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: darkGreen,
        ),
      ),
    );
  }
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
            color: darkGreen,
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
        Icon(icon, color: mainGreen, size: 28),
        const SizedBox(height: 7),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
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
        leading: Icon(icon, color: mainGreen),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 15),
        onTap: () {},
      ),
    );
  }
}
