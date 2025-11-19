import 'package:flutter/material.dart';
import 'package:liquid_swipe/liquid_swipe.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Travel Swipe Indonesia',
      theme: ThemeData(fontFamily: GoogleFonts.poppins().fontFamily),
      home: const TravelOnboardingScreen(),
    );
  }
}

class OnboardingPageModel {
  final Color color;
  final String imageUrl;
  final String title;
  final String destination;
  final String tagline;

  OnboardingPageModel({
    required this.color,
    required this.imageUrl,
    required this.title,
    required this.destination,
    required this.tagline,
  });
}

class TravelOnboardingScreen extends StatefulWidget {
  const TravelOnboardingScreen({super.key});

  @override
  State<TravelOnboardingScreen> createState() => _TravelOnboardingScreenState();
}

class _TravelOnboardingScreenState extends State<TravelOnboardingScreen>
    with SingleTickerProviderStateMixin {
  int currentPage = 0;
  late LiquidController liquidController;
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    liquidController = LiquidController();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.05), end: Offset.zero).animate(
          CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
        );

    _opacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(_animationController);

    _animationController.forward();
  }

  final List<String> imagePaths = [
    'assets/bromo.jpg',
    'assets/raja_ampat.jpg',
    'assets/ubud.jpg',
  ];

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    for (var path in imagePaths) {
      precacheImage(AssetImage(path), context);
    }
  }

  final List<OnboardingPageModel> pagesData = [
    OnboardingPageModel(
      color: const Color(0xFFD84315),
      imageUrl: 'assets/bromo.jpg',
      title: 'Keajaiban Tanah Jawa',
      destination: 'Gunung Bromo, Jawa Timur',
      tagline:
          'Saksikan panorama matahari terbit paling spektakuler di kawah purba yang megah.',
    ),
    OnboardingPageModel(
      color: const Color(0xFF1565C0),
      imageUrl: 'assets/raja_ampat.jpg',
      title: 'Surga di Ujung Timur',
      destination: 'Raja Ampat, Papua Barat Daya',
      tagline:
          'Selami kekayaan bawah laut dan gugusan pulau karst yang memukau dunia.',
    ),
    OnboardingPageModel(
      color: const Color(0xFF00695C),
      imageUrl: 'assets/ubud.jpg',
      title: 'Misteri Pulau Dewata',
      destination: 'Pura Luhur Uluwatu, Bali',
      tagline:
          'Rasakan spiritualitas dan nikmati indahnya ombak samudra dari tebing suci.',
    ),
  ];

  Widget _buildPage(OnboardingPageModel data) {
    bool isFirstPage = data == pagesData.first;

    Widget contentWidget = Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: const EdgeInsets.only(left: 40, right: 40, bottom: 120),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              data.destination,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.white70,
                shadows: const [
                  Shadow(
                    offset: Offset(1, 1),
                    blurRadius: 3,
                    color: Colors.black54,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 5.0),
            Text(
              data.title,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 42,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                letterSpacing: 1.5,
                shadows: const [
                  Shadow(
                    offset: Offset(3, 3),
                    blurRadius: 6,
                    color: Colors.black87,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30.0),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.25),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                data.tagline,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  color: Colors.white,
                  fontStyle: FontStyle.italic,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
    if (isFirstPage) {
      contentWidget = SlideTransition(
        position: _slideAnimation,
        child: FadeTransition(opacity: _opacityAnimation, child: contentWidget),
      );
    }

    return Container(
      color: data.color,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              data.imageUrl,
              fit: BoxFit.cover,
              color: Colors.black.withOpacity(0.5),
              colorBlendMode: BlendMode.darken,
            ),
          ),
          contentWidget,
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 40),
              child: Text(
                'Geser untuk petualangan berikutnya...',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.white60,
                  shadows: const [
                    Shadow(
                      offset: Offset(1, 1),
                      blurRadius: 2,
                      color: Colors.black38,
                    ),
                  ],
                ),
              ),
            ),
          ),

          Positioned(
            top: 50,
            left: 20,
            child: Row(
              children: List.generate(pagesData.length, (index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 8,
                  width: currentPage == index ? 24 : 8,
                  decoration: BoxDecoration(
                    color: currentPage == index ? Colors.white : Colors.white54,
                    borderRadius: BorderRadius.circular(12),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = pagesData.map((data) => _buildPage(data)).toList();
    final isLastPage = currentPage == pagesData.length - 1;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          LiquidSwipe(
            pages: pages,
            liquidController: liquidController,
            fullTransitionValue: 700,
            slideIconWidget: const Icon(
              Icons.arrow_back_ios_new,
              color: Colors.white,
              size: 32,
            ),
            enableLoop: false,
            waveType: WaveType.liquidReveal,
            positionSlideIcon: 0.8,
            onPageChangeCallback: (pageIndex) {
              setState(() {
                currentPage = pageIndex;
              });
            },
          ),
          Positioned(
            top: 50,
            right: 20,
            child: FadeTransition(
              opacity: _opacityAnimation,
              child: TextButton(
                onPressed: () {
                  liquidController.animateToPage(
                    page: pagesData.length - 1,
                    duration: 800,
                  );
                },
                child: Text(
                  'LEWATI',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                    shadows: const [
                      Shadow(
                        offset: Offset(1, 1),
                        blurRadius: 2,
                        color: Colors.black54,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (isLastPage)
            Positioned(
              bottom: 40,
              left: 40,
              right: 40,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.flight_takeoff, size: 24),
                label: Text(
                  'MULAI PETUALANGAN',
                  style: GoogleFonts.poppins(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: pagesData.last.color,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(35),
                  ),
                  elevation: 12,
                ),
                onPressed: () {
                  print("NAVIGASI: Memulai Aplikasi Travel!");
                },
              ),
            ),
        ],
      ),
    );
  }
}
