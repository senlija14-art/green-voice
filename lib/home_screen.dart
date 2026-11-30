
import 'package:flutter/material.dart';
import 'profile_screen.dart';

const Color mainGreen = Color(0xFF00A86B);
const Color darkGreen = Color(0xFF003D30);

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  int selectedCategory = 0;

  final List<String> categories = [
    'All', 'South Asia', 'Southeast Asia',
    'Middle East', 'Europe', 'Others',
  ];

  final List<Map<String, String>> rooms = [
    {
      'title': 'Friendly Voice Chat',
      'host': 'Ador Host',
      'members': '128',
      'country': 'Bangladesh',
    },
    {
      'title': 'Music & Friendship',
      'host': 'Live Music',
      'members': '86',
      'country': 'India',
    },
    {
      'title': 'Open Talk Room',
      'host': 'Voice Star',
      'members': '54',
      'country': 'Pakistan',
    },
    {
      'title': 'Night Voice Party',
      'host': 'Night Host',
      'members': '92',
      'country': 'Nepal',
    },
  ];

  void openRoom(String title, {bool isHost = false}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VoiceRoomScreen(
          roomTitle: title,
          isHost: isHost,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      homeContent(),
      const SimplePage(title: 'Explore'),
      const SimplePage(title: 'Messages'),
      const ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5FAF6),
      body: SafeArea(child: pages[selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) => setState(() => selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: mainGreen,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore), label: 'Explore'),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat), label: 'Messages'),
          BottomNavigationBarItem(
            icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget homeContent() {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('ADOR LIVE',
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF008B58),
                            )),
                          SizedBox(height: 5),
                          Text('Connect with friends around the world',
                            style: TextStyle(
                              color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.notifications_none,
                        color: mainGreen),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.account_balance_wallet_outlined,
                        color: mainGreen),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF00B875), Color(0xFF006B49)],
                    ),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('WELCOME TO ADOR LIVE',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      const Text(
                        'Meet new people. Talk. Share happiness.',
                        style: TextStyle(color: Colors.white)),
                      const SizedBox(height: 15),
                      ElevatedButton.icon(
                        onPressed: () {
                          openRoom('My New Room', isHost: true);
                        },
                        icon: const Icon(Icons.add),
                        label: const Text('Create Live Room'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: darkGreen,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const Text('Categories',
                  style: TextStyle(
                    fontSize: 19, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                SizedBox(
                  height: 42,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final selected = selectedCategory == index;
                      return GestureDetector(
                        onTap: () => setState(
                          () => selectedCategory = index),
                        child: Container(
                          margin: const EdgeInsets.only(right: 9),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                          decoration: BoxDecoration(
                            color: selected ? mainGreen : Colors.white,
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(
                              color: selected
                                  ? mainGreen
                                  : Colors.grey.shade300),
                          ),
                          child: Text(categories[index],
                            style: TextStyle(
                              color: selected
                                  ? Colors.white
                                  : Colors.black87,
                              fontWeight: FontWeight.w600,
                              fontSize: 12)),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 24),
                const Text('Live Voice Rooms',
                  style: TextStyle(
                    fontSize: 19, fontWeight: FontWeight.bold)),
                const SizedBox(height: 14),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final room = rooms[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 10,
                        offset: const Offset(0, 4)),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        height: 55, width: 55,
                        decoration: BoxDecoration(
                          color: mainGreen.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(15)),
                        child: const Icon(Icons.headphones,
                          color: mainGreen, size: 29),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(room['title']!,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15)),
                            const SizedBox(height: 5),
                            Text(
                              '${room['host']} • ${room['country']}',
                              style: const TextStyle(
                                color: Colors.grey, fontSize: 11)),
                            const SizedBox(height: 5),
                            Text('${room['members']} listeners',
                              style: const TextStyle(
                                color: Colors.grey, fontSize: 11)),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () => openRoom(room['title']!),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: mainGreen,
                          foregroundColor: Colors.white),
                        child: const Text('Join'),
                      ),
                    ],
                  ),
                );
              },
              childCount: rooms.length,
            ),
          ),
        ),
      ],
    );
  }
}

class VoiceRoomScreen extends StatefulWidget {
  final String roomTitle;
  final bool isHost;

  const VoiceRoomScreen({
    super.key,
    required this.roomTitle,
    this.isHost = false,
  });

  @override
  State<VoiceRoomScreen> createState() => _VoiceRoomScreenState();
}

class _VoiceRoomScreenState extends State<VoiceRoomScreen> {
  bool micOn = false;
  int selectedTab = 0;
  final TextEditingController messageController =
      TextEditingController();

  final List<String> messages = [
    'Welcome to the room! সবাই সুন্দরভাবে আড্ডা দিন।',
  ];

  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }

  void sendMessage() {
    final text = messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      messages.add('You: $text');
      messageController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF061B14),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const CircleAvatar(
                    backgroundColor: mainGreen,
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.roomTitle,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.bold)),
                        const Text('ID: 1214267',
                          style: TextStyle(color: Colors.white70)),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.power_settings_new,
                      color: Colors.white, size: 30),
                  ),
                ],
              ),
            ),
            const Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 22),
                child: Text('🏆',
                  style: TextStyle(fontSize: 25)),
              ),
            ),
            Expanded(
              flex: 5,
              child: GridView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: 8,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 8,
                  childAspectRatio: 0.85,
                ),
                itemBuilder: (context, index) {
                  final isMySeat = index == 0 && micOn;
                  return Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (index == 0) {
                            setState(() => micOn = !micOn);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Seat ${index + 1} is available for guests'),
                              ),
                            );
                          }
                        },
                        child: CircleAvatar(
                          radius: 34,
                          backgroundColor: isMySeat
                              ? mainGreen
                              : Colors.white24,
                          child: Icon(
                            isMySeat ? Icons.mic : Icons.mic_none,
                            color: Colors.white70,
                            size: 34,
                          ),
                        ),
                      ),
                      const SizedBox(height: 9),
                      Text('${index + 1}',
                        style: const TextStyle(
                          color: Colors.white, fontSize: 16)),
                    ],
                  );
                },
              ),
            ),
            Row(
              children: [
                tabButton('All', 0),
                tabButton('Message', 1),
                tabButton('Gift', 2),
              ],
            ),
            Expanded(
              flex: 4,
              child: selectedTab == 2
                  ? const Center(
                      child: Text('🎁  Gifts',
                        style: TextStyle(
                          color: Colors.white, fontSize: 22)))
                  : ListView.builder(
                      padding: const EdgeInsets.all(18),
                      itemCount: messages.length,
                      itemBuilder: (context, index) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Text(messages[index],
                          style: const TextStyle(
                            color: Colors.white, fontSize: 15)),
                      ),
                    ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.emoji_emotions,
                      color: Colors.white, size: 30),
                  ),
                  Expanded(
                    child: TextField(
                      controller: messageController,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: 'Write a message...',
                        hintStyle: const TextStyle(color: Colors.white60),
                        filled: true,
                        fillColor: Colors.white12,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide.none),
                      ),
                      onSubmitted: (_) => sendMessage(),
                    ),
                  ),
                  IconButton(
                    onPressed: sendMessage,
                    icon: const Icon(Icons.send,
                      color: mainGreen),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12, vertical: 12),
              color: Colors.black26,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  bottomButton(
                    Icons.waving_hand, 'Hi', () {}),
                  bottomButton(
                    Icons.chat_bubble, 'Chat',
                    () => setState(() => selectedTab = 1)),
                  bottomButton(
                    Icons.sports_esports, 'Game', () {}),
                  bottomButton(
                    Icons.card_giftcard, 'Gift',
                    () => setState(() => selectedTab = 2)),
                  bottomButton(
                    micOn ? Icons.mic : Icons.mic_off,
                    micOn ? 'Mic On' : 'Mic Off',
                    () => setState(() => micOn = !micOn)),
                  bottomButton(
                    Icons.exit_to_app, 'Exit',
                    () => Navigator.pop(context)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget tabButton(String title, int index) {
    final selected = selectedTab == index;
    return TextButton(
      onPressed: () => setState(() => selectedTab = index),
      child: Text(title,
        style: TextStyle(
          color: selected ? Colors.white : Colors.white60,
          fontSize: 16,
          fontWeight:
              selected ? FontWeight.bold : FontWeight.normal)),
    );
  }

  Widget bottomButton(
    IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: Colors.white24,
            child: Icon(icon, color: Colors.white, size: 23),
          ),
          const SizedBox(height: 5),
          Text(label,
            style: const TextStyle(
              color: Colors.white70, fontSize: 10)),
        ],
      ),
    );
  }
}

class SimplePage extends StatelessWidget {
  final String title;

  const SimplePage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5FAF6),
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF008B58),
      ),
      body: Center(
        child: Text(title,
          style: const TextStyle(
            fontSize: 24, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
