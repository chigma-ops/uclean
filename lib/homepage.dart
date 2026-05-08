import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:pro_car/booking.dart';
import 'profile.dart';
import 'order.dart';
import 'search_results_page.dart';
import 'payment_page.dart';

// Global notifier to receive booking from payment flow
final ValueNotifier<Map<String, dynamic>?> newBookingNotifier =
    ValueNotifier(null);

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedNavIndex = -1;
  bool _hasBooking = false;
  Map<String, dynamic>? _activeOrder;
  bool _showLogoBanner = false;
  int? _selectedPinIndex;

  final MapController _mapController = MapController();
  static const LatLng _center = LatLng(47.9184676, 106.9177016);

  final List<LatLng> _pins = const [
    LatLng(47.9184676, 106.9177016),
    LatLng(47.9210, 106.9050),
    LatLng(47.9150, 106.9300),
    LatLng(47.9230, 106.9250),
    LatLng(47.9100, 106.9100),
    LatLng(47.9260, 106.9150),
    LatLng(47.9080, 106.9350),
    LatLng(47.9300, 106.9400),
    LatLng(47.9050, 106.8950),
    LatLng(47.9170, 106.9450),
  ];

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
      'address': '456 Sukhbaatar, Ulaanbaatar',
      'rating': 4.2,
      'distance': '600m',
      'price': '20k-30k',
      'isOpen': false,
      'hours': '8:00 AM - 9:00 PM',
    },
    {
      'name': 'AutoShine Pro',
      'address': '789 Chingeltei, Ulaanbaatar',
      'rating': 4.7,
      'distance': '1.2km',
      'price': '25k-40k',
      'isOpen': true,
      'hours': '8:00 AM - 9:00 PM',
    },
    {
      'name': 'SparkleWash West',
      'address': '12 Bayangol, Ulaanbaatar',
      'rating': 4.3,
      'distance': '1.8km',
      'price': '20k-30k',
      'isOpen': true,
      'hours': '9:00 AM - 8:00 PM',
    },
    {
      'name': 'SparkleWash East',
      'address': '34 Khanui, Ulaanbaatar',
      'rating': 4.1,
      'distance': '2.4km',
      'price': '15k-25k',
      'isOpen': true,
      'hours': '8:00 AM - 10:00 PM',
    },
    {
      'name': 'AquaWash Center',
      'address': '78 Songinokhairkhan, Ulaanbaatar',
      'rating': 4.4,
      'distance': '2.9km',
      'price': '18k-28k',
      'isOpen': true,
      'hours': '8:00 AM - 9:00 PM',
    },
    {
      'name': 'CleanDrive Express',
      'address': '90 Nalaikh, Ulaanbaatar',
      'rating': 4.0,
      'distance': '3.3km',
      'price': '15k-22k',
      'isOpen': false,
      'hours': '9:00 AM - 7:00 PM',
    },
    {
      'name': 'PureWash Premium',
      'address': '55 Sukhbaatar District, Ulaanbaatar',
      'rating': 4.8,
      'distance': '3.7km',
      'price': '30k-50k',
      'isOpen': true,
      'hours': '7:00 AM - 10:00 PM',
    },
    {
      'name': 'QuickShine Auto',
      'address': '22 Bayanzurkh, Ulaanbaatar',
      'rating': 3.9,
      'distance': '4.1km',
      'price': '12k-20k',
      'isOpen': true,
      'hours': '8:00 AM - 8:00 PM',
    },
    {
      'name': 'StarWash Deluxe',
      'address': '101 Khan-Uul District, Ulaanbaatar',
      'rating': 4.6,
      'distance': '4.5km',
      'price': '25k-45k',
      'isOpen': true,
      'hours': '8:00 AM - 10:00 PM',
    },
  ];

  @override
  void initState() {
    super.initState();
    newBookingNotifier.addListener(_onNewBooking);
  }

  // ── FIX: clear notifier FIRST, then setState so the listener
  //         never re-fires during the rebuild, and mounted guard
  //         prevents calling setState on a disposed widget.
  void _onNewBooking() {
    final order = newBookingNotifier.value;
    if (order != null) {
      newBookingNotifier.value = null; // clear before setState
      if (mounted) {
        setState(() {
          _activeOrder = order;
          _hasBooking = true;
        });
      }
    }
  }

  @override
  void dispose() {
    newBookingNotifier.removeListener(_onNewBooking);
    super.dispose();
  }

  void _onLogoTap() {
    setState(() => _showLogoBanner = true);
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) setState(() => _showLogoBanner = false);
    });
  }

  void _showClosedBanner() {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.lock_clock, color: Colors.white, size: 18),
            SizedBox(width: 10),
            Text(
              'Хаалттай байна',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: Colors.white,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.red.shade700,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _onPinTap(int index) {
    setState(() {
      _selectedPinIndex = _selectedPinIndex == index ? null : index;
    });
  }

  void _dismissBanner() => setState(() => _selectedPinIndex = null);

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return GestureDetector(
      onTap: _dismissBanner,
      child: Scaffold(
        body: Stack(
          children: [
            // ── FULL SCREEN MAP ─────────────────────────
            Positioned.fill(
              child: FlutterMap(
                mapController: _mapController,
                options: MapOptions(
                  initialCenter: _center,
                  initialZoom: 13.5,
                  interactionOptions: const InteractionOptions(
                    flags: InteractiveFlag.all,
                  ),
                  onTap: (_, __) => _dismissBanner(),
                ),
                children: [
                  TileLayer(
                    urlTemplate:
                        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.example.pro_car',
                  ),
                  MarkerLayer(
                    markers: List.generate(_pins.length, (i) {
                      final isSelected = _selectedPinIndex == i;
                      return Marker(
                        point: _pins[i],
                        width: 44,
                        height: 44,
                        child: GestureDetector(
                          onTap: () => _onPinTap(i),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? Colors.white
                                  : const Color(0xFF0072DB),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFF0072DB),
                                width: 2.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF0072DB)
                                      .withOpacity(0.4),
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: ClipOval(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.asset(
                                  'assets/images/waterdrop.png',
                                  fit: BoxFit.contain,
                                  color: isSelected
                                      ? const Color(0xFF0072DB)
                                      : Colors.white,
                                  colorBlendMode: BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),

            // ── BLUE GRADIENT OVERLAY (top) ─────────────
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: topPadding + 220,
              child: IgnorePointer(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        const Color(0xFF0072DB).withOpacity(0.85),
                        const Color(0xFF0072DB).withOpacity(0.4),
                        const Color(0xFF0072DB).withOpacity(0.0),
                      ],
                      stops: const [0.0, 0.6, 1.0],
                    ),
                  ),
                ),
              ),
            ),

            // ── ATTRIBUTION ─────────────────────────────
            Positioned(
              bottom: 8,
              right: 8,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.75),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  '© OpenStreetMap contributors',
                  style: TextStyle(fontSize: 9, color: Colors.black45),
                ),
              ),
            ),

            // ── MY LOCATION BUTTON ──────────────────────
            Positioned(
              right: 16,
              bottom: 290,
              child: GestureDetector(
                onTap: () => _mapController.move(_center, 13.5),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.my_location,
                      color: Color(0xFF0072DB), size: 22),
                ),
              ),
            ),

            // ── TOP UI OVERLAY ──────────────────────────
            SafeArea(
              child: Column(
                children: [
                  _buildTopNav(),
                  _buildSearchBar(),
                  if (_hasBooking) _buildBookingCard(),
                ],
              ),
            ),

            // ── LOGO BANNER ─────────────────────────────
            if (_showLogoBanner)
              Positioned(
                top: topPadding + 68,
                left: 16,
                right: 16,
                child: Material(
                  color: Colors.transparent,
                  child: AnimatedOpacity(
                    opacity: _showLogoBanner ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 250),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0072DB),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color:
                                const Color(0xFF0072DB).withOpacity(0.4),
                            blurRadius: 14,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.info_outline,
                              color: Colors.white, size: 18),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'ProCar — Монголын шилдэг авто угаалгын апп',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

            // ── INFO BANNER ─────────────────────────────
            if (_selectedPinIndex != null)
              _buildInfoBanner(_selectedPinIndex!),

            // ── DRAGGABLE BOTTOM SHEET ──────────────────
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
                        color: Colors.black26,
                        blurRadius: 20,
                        spreadRadius: 2,
                        offset: Offset(0, -6),
                      ),
                    ],
                  ),
                  child: ListView(
                    controller: scrollController,
                    padding: EdgeInsets.zero,
                    children: [
                      Center(
                        child: Container(
                          margin:
                              const EdgeInsets.only(top: 10, bottom: 12),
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
      ),
    );
  }

  // ── INFO BANNER ──────────────────────────────
  Widget _buildInfoBanner(int index) {
    final place = _nearbyPlaces[index];
    return Positioned(
      left: 16,
      right: 16,
      bottom: MediaQuery.of(context).size.height * 0.32,
      child: GestureDetector(
        onTap: () {
          _dismissBanner();
          if (place['isOpen'] == true) {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => BookingPage(place: place)),
            );
          } else {
            _showClosedBanner();
          }
        },
        child: AnimatedOpacity(
          opacity: _selectedPinIndex != null ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 200),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEEF4FF),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'assets/images/car_wash.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        place['name'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        place['address'],
                        style: const TextStyle(
                            fontSize: 12, color: Colors.grey),
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        children: [
                          _tag(
                            place['isOpen'] ? 'Нээлттэй' : 'Хаалттай',
                            place['isOpen']
                                ? Colors.green.shade50
                                : Colors.red.shade50,
                            place['isOpen']
                                ? Colors.green
                                : Colors.red,
                          ),
                          _tag(' ${place['distance']}',
                              Colors.blue.shade50, Colors.blue),
                          _tag('${place['price']}',
                              Colors.purple.shade50, Colors.purple),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.star,
                            size: 14, color: Colors.orange),
                        const SizedBox(width: 2),
                        Text(
                          '${place['rating']}',
                          style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: place['isOpen'] == true
                            ? const Color(0xFF0072DB)
                            : Colors.grey.shade400,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.arrow_forward,
                          color: Colors.white, size: 14),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── TOP NAV ──────────────────────────────────
  Widget _buildTopNav() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: _onLogoTap,
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.92),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.10),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Padding(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 10),
                      child: Row(
                        children: [
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              Image.asset('assets/images/logo1.png',
                                  width: 30),
                              Padding(
                                padding:
                                    const EdgeInsets.only(bottom: 10),
                                child: Image.asset(
                                    'assets/images/logo2.png',
                                    height: 25),
                              ),
                            ],
                          ),
                          const SizedBox(width: 5),
                          Image.asset('assets/images/logo3.png',
                              width: 80),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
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

  Widget _navIconButton(IconData icon, int index,
      {VoidCallback? onTap}) {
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
          color: isSelected
              ? const Color(0xFF0072DB)
              : Colors.white.withOpacity(0.92),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.10),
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

  // ── SEARCH BAR ───────────────────────────────
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const SearchResultsPage(initialQuery: ''),
            ),
          );
        },
        child: Container(
          height: 46,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.92),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.10),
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
                  style:
                      TextStyle(color: Colors.black38, fontSize: 14),
                ),
              ),
              Container(
                margin: const EdgeInsets.only(right: 8),
                child: const Icon(Icons.keyboard_arrow_down,
                    color: Colors.black, size: 28),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── BOOKING CARD ─────────────────────────────
  Widget _buildBookingCard() {
    if (_activeOrder == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF0072DB),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF0072DB).withOpacity(0.35),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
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
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(
                            fontSize: 13, color: Colors.white70),
                        children: [
                          const TextSpan(text: 'Таны захиалга '),
                          TextSpan(
                            text: _activeOrder!['dateTime'] ?? '',
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _activeOrder!['carName'] ?? '',
                      style: const TextStyle(
                          fontSize: 13,
                          color: Colors.white,
                          fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _activeOrder!['placeName'] ?? '',
                      style: const TextStyle(
                          fontSize: 12, color: Colors.white70),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => setState(() {
                  _hasBooking = false;
                  _activeOrder = null;
                }),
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
              GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        OrderPage(initialOrder: _activeOrder),
                  ),
                ),
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.arrow_forward,
                      color: Colors.white, size: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── PLACE ROW ────────────────────────────────
  Widget _buildPlaceRow(Map<String, dynamic> place) {
    return GestureDetector(
      onTap: () {
        if (place['isOpen'] == true) {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => BookingPage(place: place)),
          );
        } else {
          _showClosedBanner();
        }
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
            Opacity(
              opacity: place['isOpen'] == true ? 1.0 : 0.5,
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: Colors.grey.shade100,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset(
                    'assets/images/car_wash.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          place['name'],
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: place['isOpen'] == true
                                ? Colors.black87
                                : Colors.grey,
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
                            Text('${place['rating']}',
                                style:
                                    const TextStyle(fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    place['address'],
                    style: const TextStyle(
                        fontSize: 12, color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    children: [
                      _tag(
                        place['isOpen']
                            ? 'Open ${place['hours']}'
                            : 'Хаалттай байна',
                        place['isOpen']
                            ? Colors.green.shade50
                            : Colors.red.shade50,
                        place['isOpen']
                            ? Colors.green
                            : Colors.red,
                      ),
                      _tag(' ${place['distance']}',
                          Colors.blue.shade50, Colors.blue),
                      _tag('${place['price']}',
                          Colors.purple.shade50, Colors.purple),
                    ],
                  ),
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
          color: bg, borderRadius: BorderRadius.circular(8)),
      child: Text(text, style: TextStyle(fontSize: 10, color: color)),
    );
  }
}