import 'package:flutter/material.dart';
import 'order.dart';
import 'homepage.dart';

// ─────────────────────────────────────────────
// PAYMENT PAGE
// ─────────────────────────────────────────────
class PaymentPage extends StatefulWidget {
  final Map<String, dynamic> place;
  final Map<String, dynamic> service;
  final String date;
  final String time;
  final Map<String, dynamic> car;

  const PaymentPage({
    super.key,
    required this.place,
    required this.service,
    required this.date,
    required this.time,
    required this.car,
  });

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  int _selectedPayment = -1;

  final List<Map<String, String>> _payments = [
    {'name': 'QPay'},
    {'name': 'Khan Bank'},
    {'name': 'TDB'},
    {'name': 'M Bank'},
    {'name': 'Golomt Bank'},
    {'name': 'State Bank'},
    {'name': 'XacBank'},
    {'name': 'Bogd Bank'},
    {'name': 'Chinggis Khaan Bank'},
    {'name': 'Capitron Bank'},
    {'name': 'SocialPay'},
    {'name': 'MonPay'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leadingWidth: 60,
        leading: Padding(
          padding: const EdgeInsets.only(left: 24),
          child: CircleAvatar(
            backgroundColor: Colors.white,
            radius: 20,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: const Icon(Icons.arrow_back_ios_rounded,
                    size: 16, color: Colors.black),
              ),
            ),
          ),
        ),
        title: const Text(
          'Төлбөр',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            width: double.infinity,
            height: 1,
            color: Colors.grey.shade300,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // ── PRICE ──
                  Text(
                    widget.service['price'] ?? '',
                    style: const TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0072DB),
                    ),
                  ),
                  Text(
                    widget.service['title'] ?? '',
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 20),

                  // ── ORDER SUMMARY CARD ──
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0072DB),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.calendar_today,
                            color: Colors.white),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Таны захиалга',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15),
                              ),
                              Text(
                                '${widget.date} ${widget.time}',
                                style:
                                    const TextStyle(color: Colors.white),
                              ),
                              Text(
                                widget.car['name'] ?? '',
                                style: const TextStyle(
                                    color: Colors.white70),
                              ),
                              Text(
                                widget.place['name'] ?? '',
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ── PAYMENT METHOD GRID ──
                  Expanded(
                    child: GridView.builder(
                      itemCount: _payments.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 2.3,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),
                      itemBuilder: (context, i) {
                        final item = _payments[i];
                        final selected = _selectedPayment == i;

                        return GestureDetector(
                          onTap: () =>
                              setState(() => _selectedPayment = i),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: Colors.white,
                              border: Border.all(
                                color: selected
                                    ? const Color(0xFF0072DB)
                                    : Colors.grey.shade300,
                                width: selected ? 2 : 1,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(
                                      selected ? 0.08 : 0.04),
                                  blurRadius: selected ? 12 : 6,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Center(
                              child: Text(
                                item['name']!,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: selected
                                      ? const Color(0xFF0072DB)
                                      : Colors.black87,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── PAY BUTTON ──
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: _selectedPayment == -1
                    ? Colors.grey
                    : const Color(0xFF0072DB),
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              onPressed: _selectedPayment == -1
                  ? null
                  : () {
                      final method =
                          _payments[_selectedPayment]['name']!;
                      final confirmedOrder = <String, dynamic>{
                        'placeName': widget.place['name'] ?? '',
                        'placeAddress': widget.place['address'] ?? '',
                        'rating': widget.place['rating'] ?? 0.0,
                        'hours': widget.place['hours'] ?? '',
                        'distance': widget.place['distance'] ?? '',
                        'price': widget.service['price'] ?? '',
                        'carName': widget.car['name'] ?? '',
                        'carType': widget.car['type'] ?? '',
                        'serviceName': widget.service['title'] ?? '',
                        'serviceType': widget.place['name'] ?? '',
                        'dateTime':
                            '${widget.date} ${widget.time}',
                        'paymentMethod': method,
                      };

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProcessingPage(
                            method: method,
                            order: confirmedOrder,
                          ),
                        ),
                      );
                    },
              child: const Text(
                'Төлөх',
                style: TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// PROCESSING PAGE
// ─────────────────────────────────────────────
class ProcessingPage extends StatefulWidget {
  final String method;
  final Map<String, dynamic> order;

  const ProcessingPage({
    super.key,
    required this.method,
    required this.order,
  });

  @override
  State<ProcessingPage> createState() => _ProcessingPageState();
}

class _ProcessingPageState extends State<ProcessingPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    Future.delayed(const Duration(seconds: 5), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => SuccessPage(order: widget.order),
        ),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),
      body: Center(
        child: Container(
          width: 300,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RotationTransition(
                turns: _controller,
                child: const Icon(Icons.sync,
                    size: 55, color: Color(0xFF0072DB)),
              ),
              const SizedBox(height: 20),
              const Text('Шалгаж байна',
                  style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(widget.method,
                  style: const TextStyle(color: Colors.grey)),
              const SizedBox(height: 20),
              const LinearProgressIndicator(
                color: Color(0xFF0072DB),
                backgroundColor: Color(0xFFE6F0FF),
              ),
              const SizedBox(height: 12),
              const Text('Түр хүлээнэ үү',
                  style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// SUCCESS PAGE
// ─────────────────────────────────────────────
class SuccessPage extends StatelessWidget {
  final Map<String, dynamic> order;

  const SuccessPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: const BoxDecoration(
                  color: Color(0xFFE8F5E9),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_circle,
                    color: Color(0xFF4CAF50), size: 72),
              ),

              const SizedBox(height: 24),

              const Text(
                'Амжилттай захиалагдлаа',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              const Text(
                'Таны захиалга амжилттай баталгаажлаа.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),

              const SizedBox(height: 36),

              // ── View Order button ──
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0072DB),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                    elevation: 0,
                  ),
                  onPressed: () {
                    // Navigate first, then fire notifier after the
                    // route stack has settled so HomePage's listener
                    // is active when the value changes.
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => OrderPage(initialOrder: order),
                      ),
                      (route) => route.isFirst,
                    );
                    Future.microtask(() => newBookingNotifier.value = order);
                  },
                  child: const Text(
                    'Захиалга харах',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // ── Back to home button ──
              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFF0072DB)),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: () {
                    // Navigate first, then fire notifier after the
                    // route stack has settled so HomePage's listener
                    // is active when the value changes.
                    Navigator.popUntil(context, (route) => route.isFirst);
                    Future.microtask(() => newBookingNotifier.value = order);
                  },
                  child: const Text(
                    'Нүүр хуудас руу буцах',
                    style: TextStyle(
                        color: Color(0xFF0072DB),
                        fontWeight: FontWeight.bold,
                        fontSize: 15),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}