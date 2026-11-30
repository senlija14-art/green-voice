
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://yoicutbnblnrjytgcehs.supabase.co',
    anonKey: 'sb_publishable_EWLjhL6DbfFbooH8w6IEJg_eLlR0djP',
  );

  runApp(const AdorApp());
}

const Color darkGreen = Color(0xFF004D32);
const Color mainGreen = Color(0xFF008C4A);
const Color brightGreen = Color(0xFF19D66B);

class AdorApp extends StatelessWidget {
  const AdorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ador',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool googleLoading = false;
  bool navigating = false;

  @override
  void initState() {
    super.initState();

    Supabase.instance.client.auth.onAuthStateChange.listen((authState) {
      if (authState.event == AuthChangeEvent.signedIn) {
        _openHome();
      }
    });

    if (Supabase.instance.client.auth.currentSession != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _openHome();
      });
    }
  }

  void _openHome() {
    if (!mounted || navigating) return;

    navigating = true;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => const HomeScreen(),
      ),
    );
  }

  Future<void> _googleLogin() async {
    if (googleLoading) return;

    setState(() => googleLoading = true);

    try {
      await Supabase.instance.client.auth.signInWithOAuth(
        OAuthProvider.google,
        redirectTo: 'com.ador.live://login-callback/',
      );
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Google Login failed: $error'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => googleLoading = false);
      }
    }
  }

  void _notAvailable(String method) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$method Login এখনো চালু হয়নি'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF08C95B),
                  Color(0xFF006B3D),
                  Color(0xFF003D2B),
                  Color(0xFF007B43),
                ],
              ),
            ),
          ),

          Positioned(
            top: -100,
            left: -100,
            child: _circle(330, Colors.white.withOpacity(0.12)),
          ),
          Positioned(
            top: 300,
            right: -170,
            child: _circle(340, brightGreen.withOpacity(0.16)),
          ),
          Positioned(
            bottom: 150,
            left: -130,
            child: _circle(260, brightGreen.withOpacity(0.12)),
          ),

          const Positioned(
            top: 120,
            right: 70,
            child: Icon(
              Icons.favorite,
              color: Color(0xFF16C875),
              size: 48,
            ),
          ),
          const Positioned(
            top: 250,
            left: 45,
            child: Icon(
              Icons.favorite,
              color: Color(0xFF55F28B),
              size: 54,
            ),
          ),
          const Positioned(
            top: 350,
            right: 45,
            child: Icon(
              Icons.favorite,
              color: Color(0xFF16C875),
              size: 35,
            ),
          ),

          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 180,
            child: CustomPaint(
              painter: WavePainter(),
            ),
          ),

          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                      ),
                      child: Column(
                        children: [
                          const SizedBox(height: 95),

                          Stack(
                            alignment: Alignment.center,
                            children: [
                              const Icon(
                                Icons.favorite,
                                color: Colors.white,
                                size: 125,
                              ),
                              Transform.rotate(
                                angle: -0.35,
                                child: Container(
                                  width: 145,
                                  height: 30,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 7,
                                    ),
                                    borderRadius:
                                        BorderRadius.circular(100),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 5),

                          const Text(
                            'Ador',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 76,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 2,
                            ),
                          ),

                          const SizedBox(height: 5),

                          const Text(
                            'Connect Hearts, Share Happiness',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                            ),
                          ),

                          const SizedBox(height: 65),

                          SizedBox(
                            width: double.infinity,
                            height: 68,
                            child: ElevatedButton(
                              onPressed: googleLoading
                                  ? null
                                  : _googleLogin,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: darkGreen,
                                elevation: 4,
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(45),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.center,
                                children: [
                                  const Text(
                                    'G',
                                    style: TextStyle(
                                      fontSize: 34,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF4285F4),
                                    ),
                                  ),
                                  const SizedBox(width: 18),
                                  Text(
                                    googleLoading
                                        ? 'Connecting...'
                                        : 'Continue with Google',
                                    style: const TextStyle(
                                      fontSize: 19,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 35),

                          const Row(
                            children: [
                              Expanded(
                                child: Divider(
                                  color: Colors.white,
                                  thickness: 1.5,
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 22,
                                ),
                                child: Text(
                                  'OR',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 23,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Divider(
                                  color: Colors.white,
                                  thickness: 1.5,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 30),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _socialButton(
                                icon: Icons.facebook,
                                color: const Color(0xFF1877F2),
                                onTap: () =>
                                    _notAvailable('Facebook'),
                              ),
                              const SizedBox(width: 65),
                              _socialButton(
                                icon: Icons.phone,
                                color: const Color(0xFF079D50),
                                onTap: () =>
                                    _notAvailable('Phone'),
                              ),
                            ],
                          ),

                          const SizedBox(height: 55),

                          const Text(
                            'By continuing, you agree to our',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                            ),
                          ),

                          const SizedBox(height: 10),

                          const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'User Agreement',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                              SizedBox(width: 15),
                              Text(
                                '•',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                              ),
                              SizedBox(width: 15),
                              Text(
                                'Privacy Policy',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 45),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  static Widget _circle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }

  static Widget _socialButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(60),
      child: Container(
        width: 90,
        height: 90,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Icon(
          icon,
          color: color,
          size: 52,
        ),
      ),
    );
  }
}

class WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final firstPaint = Paint()
      ..color = const Color(0xFF00B85A)
      ..style = PaintingStyle.fill;

    final firstPath = Path()
      ..moveTo(0, 45)
      ..quadraticBezierTo(size.width * 0.35, 5,
          size.width * 0.60, 55)
      ..quadraticBezierTo(size.width * 0.82, 100,
          size.width, 25)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(firstPath, firstPaint);

    final secondPaint = Paint()
      ..color = const Color(0xFF008A49)
      ..style = PaintingStyle.fill;

    final secondPath = Path()
      ..moveTo(0, 100)
      ..quadraticBezierTo(size.width * 0.35, 50,
          size.width * 0.60, 100)
      ..quadraticBezierTo(size.width * 0.82, 145,
          size.width, 75)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(secondPath, secondPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
