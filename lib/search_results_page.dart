import 'package:flutter/material.dart';
import 'package:pro_car/booking.dart';

class SearchResultsPage extends StatefulWidget {
  final String initialQuery;
  const SearchResultsPage({super.key, this.initialQuery = ''});

  @override
  State<SearchResultsPage> createState() => _SearchResultsPageState();
}

class _SearchResultsPageState extends State<SearchResultsPage> {
  late TextEditingController _searchController;
  List<Map<String, dynamic>> _results = [];
  bool _hasSearched = false;

  final List<Map<String, dynamic>> _allPlaces = [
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
      'distance': '800m',
      'price': '15k-25k',
      'isOpen': false,
      'hours': '8:00 AM - 9:00 PM',
    },
    {
      'name': 'AutoShine Pro',
      'address': '789 Bayanzurkh, Ulaanbaatar',
      'rating': 4.8,
      'distance': '1.2km',
      'price': '25k-40k',
      'isOpen': true,
      'hours': '7:00 AM - 10:00 PM',
    },
    {
      'name': 'SparkleWash West',
      'address': '321 Songinokhairkhan, Ulaanbaatar',
      'rating': 4.3,
      'distance': '2.1km',
      'price': '20k-30k',
      'isOpen': true,
      'hours': '8:00 AM - 8:00 PM',
    },
    {
      'name': 'SparkleWash East',
      'address': '654 Khanduul, Ulaanbaatar',
      'rating': 4.6,
      'distance': '1.7km',
      'price': '20k-35k',
      'isOpen': true,
      'hours': '8:00 AM - 9:00 PM',
    },
    {
      'name': 'FreshWash Center',
      'address': '111 Chingeltei, Ulaanbaatar',
      'rating': 4.1,
      'distance': '950m',
      'price': '18k-28k',
      'isOpen': true,
      'hours': '9:00 AM - 8:00 PM',
    },
  ];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initialQuery);
    if (widget.initialQuery.isNotEmpty) {
      _runSearch(widget.initialQuery);
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _runSearch(String query) {
    setState(() {
      _hasSearched = true;
      if (query.trim().isEmpty) {
        _results = [];
      } else {
        final q = query.trim().toLowerCase();
        _results = _allPlaces.where((place) {
          return (place['name'] as String).toLowerCase().contains(q) ||
              (place['address'] as String).toLowerCase().contains(q);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: _hasSearched && _results.isEmpty
                  ? _buildEmptyState()
                  : _hasSearched
                      ? _buildResultsList()
                      : _buildInitialHint(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 10),
          Expanded(
            child: Container(
              height: 46,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                controller: _searchController,
                autofocus: true,
                onChanged: _runSearch,
                onSubmitted: _runSearch,
                style: const TextStyle(fontSize: 14, color: Colors.black87),
                decoration: InputDecoration(
                  hintText: 'Авто угаалга хайх...',
                  hintStyle:
                      const TextStyle(color: Colors.black38, fontSize: 14),
                  prefixIcon: const Icon(Icons.search,
                      color: Colors.black45, size: 20),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? GestureDetector(
                          onTap: () {
                            _searchController.clear();
                            _runSearch('');
                          },
                          child: const Icon(Icons.close,
                              color: Colors.black38, size: 18),
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 13),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon box
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: const Color(0xFFE8F1FB),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(Icons.search_off_rounded,
                  size: 32, color: Color(0xFF0072DB)),
            ),
            const SizedBox(height: 20),
            const Text(
              'Уучлаарай таны хайсан байршлын ойр хавьд\nмашин угаалгын газар олсонгүй.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.black45,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 28),
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 32, vertical: 14),
                decoration: BoxDecoration(
                  color: const Color(0xFF0072DB),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Text(
                  'Нүүр хуудасруу буцах',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildResultsList() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        Text(
          '${_results.length} үр дүн олдлоо',
          style: const TextStyle(
              fontSize: 13,
              color: Colors.black45,
              fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 12),
        ..._results.map((place) => _buildPlaceRow(place)).toList(),
      ],
    );
  }
  Widget _buildInitialHint() {
    return const Center(
      child: Text(
        'Хайлт хийнэ үү...',
        style: TextStyle(fontSize: 14, color: Colors.black38),
      ),
    );
  }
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
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(10),
            ),
            child:      Container(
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
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      place['name'],
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.orange[100],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.star,
                              color: Color(0xFFFFC107), size: 12),
                          const SizedBox(width: 2),
                          Text(
                            '${place['rating']}',
                            style: const TextStyle(
                                fontSize: 11, fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined,
                        size: 12, color: Colors.black45),
                    const SizedBox(width: 2),
                    Expanded(
                      child: Text(
                        place['address'],
                        style: const TextStyle(
                            fontSize: 12, color: Colors.black45),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _tag(
                      place['isOpen']
                          ? '● Open ${place['hours']}'
                          : '● Closed ${place['hours']}',
                      place['isOpen']
                          ? const Color(0xFFE6F9F0)
                          : const Color(0xFFFFEEEE),
                      place['isOpen']
                          ? const Color(0xFF34C759)
                          : Colors.redAccent,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    _tag('🔊 ${place['distance']}',
                        const Color(0xFFFFF8E1), Colors.orange),
                    const SizedBox(width: 4),
                    _tag('🖥 ${place['price']}',
                        const Color(0xFFE8F0FE), const Color(0xFF0072DB)),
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

  Widget _tag(String label, Color bg, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          color: textColor,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}