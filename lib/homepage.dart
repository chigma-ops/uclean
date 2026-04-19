import 'package:flutter/material.dart';
import 'package:pro_car/booking.dart';
import 'wallet.dart';
import 'profile.dart';
import 'order.dart';
import 'search_results_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedNavIndex = -1;
  bool _hasBooking = true;

  final List<Map<String, dynamic>> _nearbyPlaces = [
    {
      'name': 'SparkleWash Downtown',
      'address': '123 Khan-Uul, Ulaanbaatar',
      'rating': 4.5,
      'distance': '300m',
      'price': '20k-30k',
      'isOpen': true,
      'hours': '8:00 AM - 9:00 PM',
    },
    {
      'name': 'SparkleWash Uptown',
      'address': '123 Khan-Uul, Ulaanbaatar',
      'rating': 4.5,
      'distance': '300m',
      'price': '20k-30k',
      'isOpen': false,
      'hours': '8:00 AM - 9:00 PM',
    },
    {
      'name': 'AutoShine Pro',
      'address': '123 Khan-Uul, Ulaanbaatar',
      'rating': 4.5,
      'distance': '300m',
      'price': '20k-30k',
      'isOpen': true,
      'hours': '8:00 AM - 9:00 PM',
    },
    {
      'name': 'SparkleWash West',
      'address': '123 Khan-Uul, Ulaanbaatar',
      'rating': 4.5,
      'distance': '300m',
      'price': '20k-30k',
      'isOpen': true,
      'hours': '8:00 AM - 9:00 PM',
    },
    {
      'name': 'SparkleWash East',
      'address': '123 Khan-Uul, Ulaanbaatar',
      'rating': 4.5,
      'distance': '300m',
      'price': '20k-30k',
      'isOpen': true,
      'hours': '8:00 AM - 9:00 PM',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Blue gradient background at top
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 160,
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF0072DB),
                    Color(0x000072DB),
                  ],
                ),
              ),
            ),
          ),

          // Top content (nav + search + booking card)
          SafeArea(
            child: Column(
              children: [
                _buildTopNav(),
                _buildSearchBar(),
                if (_hasBooking) _buildBookingCard(),
              ],
            ),
          ),

          // Draggable bottom sheet with nearby places
          DraggableScrollableSheet(
            initialChildSize: 0.28,
            minChildSize: 0.28,
            maxChildSize: 0.85,
            builder: (context, scrollController) {
              return Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(20)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 16,
                      offset: Offset(0, -4),
                    ),
                  ],
                ),
                child: ListView(
                  controller: scrollController,
                  padding: EdgeInsets.zero,
                  children: [
                    // Drag handle
                    Center(
                      child: Container(
                        margin: const EdgeInsets.only(top: 10, bottom: 12),
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),

                    const Padding(
                      padding: EdgeInsets.fromLTRB(16, 0, 16, 12),
                      child: Text(
                        'Ойрхон байршилууд',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),

                    ..._nearbyPlaces
                        .map((place) => _buildPlaceRow(place))
                        .toList(),

                    const SizedBox(height: 20),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // ── Top navigation bar ────────────────────────────────────────────────────
  Widget _buildTopNav() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Row(
        children: [
          // Logo container
          Expanded(
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      children: [
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            Image.asset("assets/images/logo1.png", width: 30),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Image.asset("assets/images/logo2.png",
                                  height: 25),
                            ),
                          ],
                        ),
                        const SizedBox(width: 5),
                        Image.asset("assets/images/logo3.png", width: 80),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(width: 8),
          _navIconButton(Icons.wallet, 0, onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const WalletPage()),
            ).then((_) => setState(() => _selectedNavIndex = -1));
          }),

          const SizedBox(width: 8),
          _navIconButton(Icons.person_outline, 1, onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfilePage()),
            ).then((_) => setState(() => _selectedNavIndex = -1));
          }),

          const SizedBox(width: 8),
          _navIconButton(Icons.description_outlined, 2, onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const OrderPage()),
            ).then((_) => setState(() => _selectedNavIndex = -1));
          }),
        ],
      ),
    );
  }

  Widget _navIconButton(IconData icon, int index, {VoidCallback? onTap}) {
    final isSelected = _selectedNavIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() => _selectedNavIndex = index);
        onTap?.call();
      },
      child: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF0072DB) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(
          icon,
          color: isSelected ? Colors.white : Colors.black,
          size: 22,
        ),
      ),
    );
  }

  // ── Search bar (tappable — opens SearchResultsPage) ───────────────────────
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const SearchResultsPage(initialQuery: ''),
            ),
          );
        },
        child: Container(
          height: 46,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              const SizedBox(width: 14),
              const Icon(Icons.search, color: Colors.black, size: 20),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Авто угаалга хайх...',
                  style: TextStyle(color: Colors.black38, fontSize: 14),
                ),
              ),
              Container(
                margin: const EdgeInsets.only(right: 8),
                width: 30,
                height: 30,
                child: const Icon(Icons.keyboard_arrow_down,
                    color: Colors.black, size: 30),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Active booking card ───────────────────────────────────────────────────
  Widget _buildBookingCard() {
  return Padding(
    padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
    child: Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0072DB),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0072DB).withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            // Icon
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(50),
              ),
              child: const Icon(Icons.calendar_month,
                  color: Colors.white, size: 20),
            ),

            const SizedBox(width: 12),

            // Texts
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(fontSize: 13, color: Colors.white70),
                      children: [
                        TextSpan(text: 'Таны захиалга '),
                        TextSpan(
                          text: 'Маргааш',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'BMW X5 - Signature...',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'Fresh Car Wash',
                    style: TextStyle(fontSize: 12, color: Colors.white70),
                  ),
                ],
              ),
            ),

            // ❌ CLOSE BUTTON
            GestureDetector(
              onTap: () => setState(() => _hasBooking = false),
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.close,
                    color: Colors.white, size: 16),
              ),
            ),

            const SizedBox(width: 8),

            // ✅ FIXED ARROW BUTTON (NAVIGATES)
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const OrderPage(),
                  ),
                );
              },
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.arrow_forward,
                  color: Colors.white,
                  size: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

  // ── Place card ────────────────────────────────────────────────────────────
   Widget _buildPlaceRow(Map<String, dynamic> place) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => BookingPage(place: place),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 12,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // IMAGE ICON
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: Colors.grey.shade100,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.asset(
                  "assets/images/car_wash.png",
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // NAME + RATING
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          place['name'],
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.amber.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.star,
                                size: 14, color: Colors.orange),
                            const SizedBox(width: 2),
                            Text(
                              '${place['rating']}',
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  Text(
                    place['address'],
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // TAGS
                  Row(
                    children: [
                      _tag(
                        place['isOpen']
                            ? "Open ${place['hours']}"
                            : "Closed",
                        place['isOpen']
                            ? Colors.green.shade50
                            : Colors.red.shade50,
                        place['isOpen'] ? Colors.green : Colors.red,
                      ),
                      const SizedBox(width: 6),
                      _tag("📍 ${place['distance']}", Colors.blue.shade50,
                          Colors.blue),
                      const SizedBox(width: 6),
                      _tag("💰 ${place['price']}", Colors.purple.shade50,
                          Colors.purple),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _tag(String text, Color bg, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 10, color: color),
      ),
    );
  }
}