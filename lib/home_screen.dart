
import 'package:flutter/material.dart';
import 'profile_screen.dart';

const Color mainGreen = Color(0xFF00D879);
const Color darkGreen = Color(0xFF061B14);
const Color cardGreen = Color(0xFF102A20);

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedNav = 0;
  int selectedTab = 1;

  final List<Map<String, String>> rooms = [
    {
      'name': 'Happy Party',
      'host': 'Happy Friends',
      'members': '128',
      'image': 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=600',
    },
    {
      'name': 'Music Room',
      'host': 'Music Lovers',
      'members': '86',
      'image': 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=600',
    },
    {
      'name': 'Friends Talk',
      'host': 'Best Friends',
      'members': '54',
      'image': 'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=600',
    },
    {
      'name': 'Love Room',
      'host': 'Love Community',
      'members': '92',
      'image': 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=600',
    },
  ];

  void openRoom(String title, int seats) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VoiceRoomScreen(
          roomTitle: title,
          seatCount: seats,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      homeContent(),
      partyContent(),
      const SimplePage(title: 'Live'),
      const SimplePage(title: 'Inbox'),
      const ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: darkGreen,
      body: SafeArea(child: pages[selectedNav]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedNav,
        onTap: (i) => setState(() => selectedNav = i),
        backgroundColor: const Color(0xFF0B241A),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: mainGreen,
        unselectedItemColor: Colors.white54,
        showUnselectedLabels: true,
        selectedFontSize: 11,
        unselectedFontSize: 10,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.groups_rounded), label: 'Party'),
          BottomNavigationBarItem(icon: Icon(Icons.live_tv_rounded), label: 'Live'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Inbox'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  Widget homeContent() {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: Column(
              children: [
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 23,
                      backgroundColor: mainGreen,
                      child: Icon(Icons.person, color: Colors.white, size: 27),
                    ),
                    const SizedBox(width: 9),
                    const Icon(Icons.workspace_premium, color: Color(0xFFFFD45B), size: 28),
                    const Spacer(),
                    const Text(
                      'Ador',
                      style: TextStyle(
                        fontSize: 31,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.notifications_none, color: Colors.white, size: 27),
                    ),
                    const Icon(Icons.emoji_events, color: Color(0xFFFFD45B), size: 28),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    tab('Following', 0),
                    tab('Party', 1),
                    tab('Live', 2),
                    const Spacer(),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.search, color: Colors.white, size: 27),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  height: 190,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF087F4A),
                        Color(0xFF003D2B),
                        Color(0xFF061A13),
                      ],
                    ),
                    border: Border.all(color: mainGreen.withOpacity(0.55)),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        right: 8,
                        top: 15,
                        child: Icon(Icons.mic, size: 125, color: mainGreen.withOpacity(0.85)),
                      ),
                      Positioned(
                        left: 18,
                        top: 25,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('WELCOME TO', style: TextStyle(color: Colors.white70, fontSize: 13, letterSpacing: 2)),
                            const Text('ADOR', style: TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w900)),
                            const Text('Voice Chat Room', style: TextStyle(color: Color(0xFF7BFFB8), fontSize: 15, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 17),
                            ElevatedButton(
                              onPressed: () => setState(() => selectedNav = 1),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: mainGreen,
                                foregroundColor: darkGreen,
                              ),
                              child: const Text('Join Now'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 13),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [dot(true), dot(false), dot(false)],
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    const Text('Popular Rooms', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                    const Spacer(),
                    TextButton(
                      onPressed: () => setState(() => selectedNav = 1),
                      child: const Text('See All  ›', style: TextStyle(color: mainGreen)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(14, 0, 14, 20),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final room = rooms[index];
                return GestureDetector(
                  onTap: () => openRoom(room['name']!, 8),
                  child: Container(
                    decoration: BoxDecoration(
                      color: cardGreen,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white12),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.network(
                                room['image']!,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  color: const Color(0xFF174332),
                                  child: const Icon(Icons.person, color: Colors.white54, size: 55),
                                ),
                              ),
                              const Positioned(
                                top: 8,
                                left: 8,
                                child: Row(
                                  children: [
                                    Icon(Icons.circle, color: Colors.red, size: 9),
                                    SizedBox(width: 4),
                                    Text('LIVE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11)),
                                  ],
                                ),
                              ),
                              Positioned(
                                right: 8,
                                bottom: 8,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(15)),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.headphones, size: 13, color: Colors.white),
                                      const SizedBox(width: 4),
                                      Text(room['members']!, style: const TextStyle(color: Colors.white, fontSize: 11)),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(9, 8, 9, 9),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(room['name']!, maxLines: 1, overflow: TextOverflow.ellipsis,
                                style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(Icons.person, size: 13, color: mainGreen),
                                  const SizedBox(width: 4),
                                  Expanded(
                                    child: Text(room['host']!, maxLines: 1, overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(color: Colors.white60, fontSize: 10)),
                                  ),
                                  const Icon(Icons.mic, size: 17, color: mainGreen),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
              childCount: rooms.length,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 13,
              crossAxisSpacing: 12,
              childAspectRatio: 0.91,
            ),
          ),
        ),
      ],
    );
  }

  Widget partyContent() {
    const seatOptions = [8, 10, 12, 16, 20, 30];

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Voice Party', style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                const Text('Choose your favorite room', style: TextStyle(color: Colors.white60, fontSize: 14)),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFF087F4A), Color(0xFF003D2B)]),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.graphic_eq, color: Colors.white, size: 38),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('ADOR PARTY ROOMS', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold)),
                            Text('Talk, meet and enjoy together', style: TextStyle(color: Colors.white70, fontSize: 12)),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => openRoom('My Ador Room', 8),
                        icon: const Icon(Icons.add_circle, color: Colors.white, size: 32),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                const Text('Choose Microphone Seats', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final count = seatOptions[index];
                return GestureDetector(
                  onTap: () => openRoom('$count Mic Party Room', count),
                  child: Container(
                    decoration: BoxDecoration(
                      color: cardGreen,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: mainGreen.withOpacity(0.45)),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: mainGreen.withOpacity(0.13),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.mic, color: mainGreen, size: 32),
                        ),
                        const SizedBox(height: 12),
                        Text('$count Microphones', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                        const SizedBox(height: 5),
                        const Text('Enter Room  ›', style: TextStyle(color: mainGreen, fontSize: 12)),
                      ],
                    ),
                  ),
                );
              },
              childCount: seatOptions.length,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 13,
              crossAxisSpacing: 12,
              childAspectRatio: 1.05,
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 25)),
      ],
    );
  }

  Widget tab(String title, int index) {
    final active = selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => selectedTab = index),
      child: Padding(
        padding: const EdgeInsets.only(right: 18, bottom: 8),
        child: Column(
          children: [
            Text(title, style: TextStyle(
              color: active ? Colors.white : Colors.white54,
              fontSize: 15,
              fontWeight: active ? FontWeight.bold : FontWeight.normal,
            )),
            const SizedBox(height: 6),
            if (active)
              Container(width: 27, height: 3, decoration: BoxDecoration(
                color: mainGreen,
                borderRadius: BorderRadius.circular(5),
              )),
          ],
        ),
      ),
    );
  }

  Widget dot(bool active) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 3),
      width: active ? 19 : 6,
      height: 6,
      decoration: BoxDecoration(
        color: active ? mainGreen : Colors.white30,
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }
}

class VoiceRoomScreen extends StatefulWidget {
  final String roomTitle;
  final int seatCount;

  const VoiceRoomScreen({
    super.key,
    required this.roomTitle,
    required this.seatCount,
  });

  @override
  State<VoiceRoomScreen> createState() => _VoiceRoomScreenState();
}

class _VoiceRoomScreenState extends State<VoiceRoomScreen> {
  bool micOn = false;

  @override
  Widget build(BuildContext context) {
    final columns = widget.seatCount <= 12 ? 4 : 5;

    return Scaffold(
      backgroundColor: darkGreen,
      appBar: AppBar(
        backgroundColor: darkGreen,
        foregroundColor: Colors.white,
        title: Text(widget.roomTitle),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.share)),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 18),
          Text(
            '${widget.seatCount} MIC VOICE ROOM',
            style: const TextStyle(color: mainGreen, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text('Welcome to Ador Party', style: TextStyle(color: Colors.white60)),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(18),
              itemCount: widget.seatCount,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                mainAxisSpacing: 18,
                crossAxisSpacing: 8,
                childAspectRatio: 0.78,
              ),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Seat ${index + 1} selected')),
                    );
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: widget.seatCount >= 20 ? 22 : 27,
                        backgroundColor: cardGreen,
                        child: Icon(
                          Icons.mic_none,
                          color: mainGreen,
                          size: widget.seatCount >= 20 ? 23 : 28,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Seat ${index + 1}',
                        style: const TextStyle(color: Colors.white, fontSize: 10),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () => setState(() => micOn = !micOn),
                  icon: Icon(micOn ? Icons.mic : Icons.mic_off),
                  label: Text(micOn ? 'Mic On' : 'Mic Off'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mainGreen,
                    foregroundColor: darkGreen,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.chat, color: Colors.white, size: 28),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.exit_to_app, color: Colors.redAccent, size: 28),
                ),
              ],
            ),
          ),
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
      backgroundColor: darkGreen,
      appBar: AppBar(
        backgroundColor: darkGreen,
        foregroundColor: Colors.white,
        title: Text(title),
      ),
      body: Center(
        child: Text(
          title,
          style: const TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
