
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
      'image':
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=600',
    },
    {
      'name': 'Music Room',
      'host': 'Music Lovers',
      'members': '86',
      'image':
          'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=600',
    },
    {
      'name': 'Friends Talk',
      'host': 'Best Friends',
      'members': '54',
      'image':
          'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=600',
    },
    {
      'name': 'Love Room',
      'host': 'Love Community',
      'members': '92',
      'image':
          'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=600',
    },
  ];

  void openRoom(String title) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VoiceRoomScreen(roomTitle: title),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      homeContent(),
      const SimplePage(title: 'Party'),
      const SimplePage(title: 'Live'),
      const SimplePage(title: 'Inbox'),
      const ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: darkGreen,
      body: SafeArea(child: pages[selectedNav]),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF0B241A),
          border: Border(
            top: BorderSide(color: Colors.white12),
          ),
        ),
        child: BottomNavigationBar(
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
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.groups_rounded),
              label: 'Party',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.live_tv_rounded),
              label: 'Live',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.chat_bubble_outline),
              label: 'Inbox',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: 'Profile',
            ),
          ],
        ),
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
                // TOP HEADER
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 23,
                      backgroundColor: mainGreen,
                      child: Icon(Icons.person,
                          color: Colors.white, size: 27),
                    ),
                    const SizedBox(width: 9),
                    const Icon(Icons.workspace_premium,
                        color: Color(0xFFFFD45B), size: 28),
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
                      icon: const Icon(Icons.notifications_none,
                          color: Colors.white, size: 27),
                    ),
                    const Icon(Icons.emoji_events,
                        color: Color(0xFFFFD45B), size: 28),
                  ],
                ),

                const SizedBox(height: 20),

                // FOLLOWING PARTY LIVE
                Row(
                  children: [
                    tab('Following', 0),
                    tab('Party', 1),
                    tab('Live', 2),
                    const Spacer(),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.search,
                          color: Colors.white, size: 27),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // WELCOME BANNER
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
                    border: Border.all(
                      color: mainGreen.withOpacity(0.55),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: mainGreen.withOpacity(0.15),
                        blurRadius: 18,
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        right: 8,
                        top: 15,
                        child: Icon(
                          Icons.mic,
                          size: 125,
                          color: mainGreen.withOpacity(0.85),
                        ),
                      ),
                      Positioned(
                        left: 18,
                        top: 25,
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'WELCOME TO',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                                letterSpacing: 2,
                              ),
                            ),
                            const Text(
                              'ADOR',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 34,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const Text(
                              'Voice Chat Room',
                              style: TextStyle(
                                color: Color(0xFF7BFFB8),
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 17),
                            ElevatedButton(
                              onPressed: () =>
                                  openRoom('My Ador Room'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: mainGreen,
                                foregroundColor: darkGreen,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 10,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(25),
                                ),
                              ),
                              child: const Text(
                                'Join Now',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 13),

                // BANNER DOTS
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    dot(true),
                    dot(false),
                    dot(false),
                  ],
                ),

                const SizedBox(height: 22),

                // POPULAR ROOMS TITLE
                Row(
                  children: [
                    const Text(
                      'Popular Rooms',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        'See All  ›',
                        style: TextStyle(
                          color: mainGreen,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),
              ],
            ),
          ),
        ),

        // FOUR ROOM CARDS
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(14, 0, 14, 20),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final room = rooms[index];
                return GestureDetector(
                  onTap: () => openRoom(room['name']!),
                  child: Container(
                    decoration: BoxDecoration(
                      color: cardGreen,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.white12,
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.network(
                                room['image']!,
                                fit: BoxFit.cover,
                                errorBuilder:
                                    (context, error, stack) {
                                  return Container(
                                    color: const Color(0xFF174332),
                                    child: const Icon(
                                      Icons.person,
                                      color: Colors.white54,
                                      size: 55,
                                    ),
                                  );
                                },
                              ),
                              const Positioned(
                                top: 8,
                                left: 8,
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.circle,
                                      color: Colors.red,
                                      size: 9,
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      'LIVE',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Positioned(
                                right: 8,
                                bottom: 8,
                                child: Container(
                                  padding:
                                      const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.black54,
                                    borderRadius:
                                        BorderRadius.circular(15),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.headphones,
                                        size: 13,
                                        color: Colors.white,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        room['members']!,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(
                              9, 8, 9, 9),
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                room['name']!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.person,
                                    size: 13,
                                    color: mainGreen,
                                  ),
                                  const SizedBox(width: 4),
                                  Expanded(
                                    child: Text(
                                      room['host']!,
                                      maxLines: 1,
                                      overflow:
                                          TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Colors.white60,
                                        fontSize: 10,
                                      ),
                                    ),
                                  ),
                                  const Icon(
                                    Icons.mic,
                                    size: 17,
                                    color: mainGreen,
                                  ),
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
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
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

  Widget tab(String title, int index) {
    final active = selectedTab == index;

    return GestureDetector(
      onTap: () => setState(() => selectedTab = index),
      child: Padding(
        padding: const EdgeInsets.only(right: 18, bottom: 8),
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(
                color: active ? Colors.white : Colors.white54,
                fontSize: 15,
                fontWeight:
                    active ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            const SizedBox(height: 6),
            if (active)
              Container(
                width: 27,
                height: 3,
                decoration: BoxDecoration(
                  color: mainGreen,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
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

// VOICE ROOM
class VoiceRoomScreen extends StatefulWidget {
  final String roomTitle;

  const VoiceRoomScreen({
    super.key,
    required this.roomTitle,
  });

  @override
  State<VoiceRoomScreen> createState() =>
      _VoiceRoomScreenState();
}

class _VoiceRoomScreenState extends State<VoiceRoomScreen> {
  bool micOn = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkGreen,
      appBar: AppBar(
        backgroundColor: darkGreen,
        foregroundColor: Colors.white,
        title: Text(widget.roomTitle),
      ),
      body: Column(
        children: [
          const SizedBox(height: 25),
          const Text(
            'VOICE CHAT ROOM',
            style: TextStyle(
              color: mainGreen,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: 8,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 20,
                crossAxisSpacing: 10,
              ),
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: cardGreen,
                      child: Icon(
                        Icons.mic_none,
                        color: mainGreen,
                        size: 30,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      'Seat ${index + 1}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: ElevatedButton.icon(
              onPressed: () =>
                  setState(() => micOn = !micOn),
              icon: Icon(
                micOn ? Icons.mic : Icons.mic_off,
              ),
              label: Text(micOn ? 'Mic On' : 'Mic Off'),
              style: ElevatedButton.styleFrom(
                backgroundColor: mainGreen,
                foregroundColor: darkGreen,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// OTHER PAGES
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
          style: const TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
