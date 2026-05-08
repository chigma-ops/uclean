import 'package:flutter/material.dart';

// ─────────────────────────────────────────────
// ORDER PAGE
// ─────────────────────────────────────────────
class OrderPage extends StatefulWidget {
  final Map<String, dynamic>? initialOrder;
  

  const OrderPage({super.key, this.initialOrder});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  Map<String, dynamic>? _order;

  final List<Map<String, String>> _schedule = [
    {'day': 'Даваа', 'time': 'Амарна', 'open': 'false'},
    {'day': 'Мягмар', 'time': '08:00 - 21:00', 'open': 'true'},
    {'day': 'Лхагва', 'time': '08:00 - 21:00', 'open': 'true'},
    {'day': 'Пүрэв', 'time': '08:00 - 21:00', 'open': 'true'},
    {'day': 'Баасан', 'time': '08:00 - 21:00', 'open': 'true'},
    {'day': 'Бямба', 'time': '09:00 - 18:00', 'open': 'true'},
    {'day': 'Ням', 'time': '09:00 - 18:00', 'open': 'true'},
  ];

  final int _todayIndex = DateTime.now().weekday - 1;

  @override
  void initState() {
    super.initState();
    _order = widget.initialOrder;
  }

  // ── CANCEL REASON BOTTOM SHEET ─────────────
  Future<void> _showCancelReasonSheet() async {
    final reasons = [
      'Захиалга андуурч хийсэн',
      'Цаг амжихгүй',
      'Үнэ өндөр байна',
      'Өөр газар очно',
    ];

    String? selected;

    await showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Drag handle
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Title
                    const Text(
                      'Цуцлах шалтгаанаа сонгоно уу',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Таны санал бидэнд үйлчилгээг сайжруулахад\nтуслах болно.',
                      style: TextStyle(fontSize: 13, color: Colors.grey, height: 1.5),
                    ),
                    const SizedBox(height: 20),

                    // Reason options
                    ...reasons.map((reason) {
                      final isSelected = selected == reason;
                      return GestureDetector(
                        onTap: () => setSheetState(() => selected = reason),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 14),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFFEEF4FF)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSelected
                                  ? const Color(0xFF0072DB)
                                  : Colors.grey.shade200,
                              width: isSelected ? 1.5 : 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 22,
                                height: 22,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: isSelected
                                        ? const Color(0xFF0072DB)
                                        : Colors.grey.shade400,
                                    width: 2,
                                  ),
                                  color: isSelected
                                      ? const Color(0xFF0072DB)
                                      : Colors.white,
                                ),
                                child: isSelected
                                    ? const Icon(Icons.check,
                                        color: Colors.white, size: 13)
                                    : null,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                reason,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: isSelected
                                      ? FontWeight.w600
                                      : FontWeight.normal,
                                  color: isSelected
                                      ? const Color(0xFF0072DB)
                                      : Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),

                    const SizedBox(height: 8),

                    // Submit button
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: selected == null
                            ? null
                            : () {
                                Navigator.pop(ctx);
                                _cancelOrder();
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: selected == null
                              ? const Color(0xFF0072DB).withOpacity(0.4)
                              : const Color(0xFF0072DB),
                          disabledBackgroundColor:
                              const Color(0xFF0072DB).withOpacity(0.4),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'Илгээх',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _cancelOrder() {
    setState(() => _order = null);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Захиалга амжилттай цуцлагдлаа'),
        backgroundColor: const Color.fromARGB(255, 53, 229, 62),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // ── SCHEDULE BOTTOM SHEET ──────────────────
  void _showScheduleSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2)),
              ),
              const SizedBox(height: 18),
              Row(children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                      color: const Color(0xFFEEF4FF),
                      borderRadius: BorderRadius.circular(10)),
                  child: const Icon(Icons.access_time,
                      color: Color(0xFF0072DB), size: 20),
                ),
                const SizedBox(width: 12),
                const Text('Ажиллах цагийн хуваарь',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87)),
              ]),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade200),
                    borderRadius: BorderRadius.circular(14)),
                child: Column(
                  children: _schedule.asMap().entries.map((e) {
                    final i = e.key;
                    final item = e.value;
                    final isToday = i == _todayIndex;
                    final isOpen = item['open'] == 'true';
                    final isLast = i == _schedule.length - 1;

                    return Column(children: [
                      Container(
                        color: isToday
                            ? const Color(0xFFEEF4FF)
                            : Colors.transparent,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 13),
                          child: Row(children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: isToday
                                      ? const Color(0xFF0072DB)
                                      : Colors.transparent),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(item['day']!,
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: isToday
                                          ? FontWeight.w600
                                          : FontWeight.normal,
                                      color: isToday
                                          ? const Color(0xFF0072DB)
                                          : Colors.black87)),
                            ),
                            if (isToday)
                              Container(
                                margin: const EdgeInsets.only(right: 8),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                    color: const Color(0xFF0072DB),
                                    borderRadius: BorderRadius.circular(20)),
                                child: const Text('Өнөөдөр',
                                    style: TextStyle(
                                        fontSize: 10,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w500)),
                              ),
                            Text(item['time']!,
                                style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    color: isOpen
                                        ? Colors.black87
                                        : Colors.red.shade400)),
                          ]),
                        ),
                      ),
                      if (!isLast)
                        Divider(
                            height: 1,
                            color: Colors.grey.shade200,
                            indent: 34),
                    ]);
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── BUILD ──────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final hasOrder = _order != null;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leadingWidth: 60,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: CircleAvatar(
            backgroundColor: Colors.white,
            radius: 20,
            child: GestureDetector(
              onTap: () => Navigator.maybePop(context),
              child: Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(20)),
                child: const Icon(Icons.arrow_back_ios_rounded,
                    size: 16, color: Colors.black87),
              ),
            ),
          ),
        ),
        title: const Text('Захиалга',
            style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.bold)),
        actions: [
          if (hasOrder)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: GestureDetector(
                onTap: _showCancelReasonSheet, // ← now opens bottom sheet
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(10)),
                  child: const Icon(Icons.delete_outline,
                      size: 18, color: Colors.black87),
                ),
              ),
            )
          else
            const SizedBox(width: 52),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: Colors.grey.shade200),
        ),
      ),
      body: hasOrder ? _buildOrderBody() : _buildEmptyState(),
    );
  }

  // ── EMPTY STATE ────────────────────────────
  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                  color: const Color(0xFFEEF4FF),
                  borderRadius: BorderRadius.circular(28)),
              child: const Icon(Icons.local_car_wash,
                  color: Color(0xFF0072DB), size: 48),
            ),
            const SizedBox(height: 20),
            const Text(
              'Одоохондоо захиалга алга',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            const Text(
              'Та автомашинаа угаалгахаар\nзахиалга өгөх боломжтой.',
              style: TextStyle(fontSize: 13, color: Colors.grey, height: 1.6),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // ── ORDER BODY ─────────────────────────────
  Widget _buildOrderBody() {
    final o = _order!;

    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            height: 180,
            width: double.infinity,
            color: const Color(0xFFE4EBF0),
            child: CustomPaint(
              painter: _MapPainter(),
              child: const Center(
                child: Icon(Icons.location_on,
                    color: Color(0xFFE53935), size: 42),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _surfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(10)),
                          child: const Icon(Icons.local_car_wash,
                              color: Color(0xFF0072DB), size: 26),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(o['placeName'] ?? '',
                                  style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87)),
                              const SizedBox(height: 3),
                              Row(children: [
                                const Icon(Icons.location_on,
                                    size: 13, color: Colors.grey),
                                const SizedBox(width: 2),
                                Flexible(
                                  child: Text(o['placeAddress'] ?? '',
                                      style: const TextStyle(
                                          fontSize: 12, color: Colors.grey)),
                                ),
                              ]),
                            ],
                          ),
                        ),
                        Row(children: [
                          const Icon(Icons.star,
                              color: Color(0xFFFFC107), size: 16),
                          const SizedBox(width: 2),
                          Text(o['rating'].toString(),
                              style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87)),
                        ]),
                      ]),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          if ((o['hours'] ?? '').isNotEmpty)
                            _tag('• ${o['hours']}', const Color(0xFF2E7D32),
                                const Color(0xFFE8F5E9)),
                          if ((o['distance'] ?? '').isNotEmpty)
                            _tag(' ${o['distance']}', const Color(0xFFE65100),
                                const Color(0xFFFFF3E0)),
                          if ((o['price'] ?? '').isNotEmpty)
                            _tag(o['price'], const Color(0xFF0D47A1),
                                const Color(0xFFE3F2FD)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.phone_outlined,
                                size: 16, color: Color(0xFF0072DB)),
                            label: const Text('Залгах',
                                style: TextStyle(
                                    color: Color(0xFF0072DB),
                                    fontWeight: FontWeight.w600)),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Color(0xFF0072DB)),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                              padding:
                                  const EdgeInsets.symmetric(vertical: 11),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.location_on_outlined,
                                size: 16, color: Colors.white),
                            label: const Text('Байрлал',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF0072DB),
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                              padding:
                                  const EdgeInsets.symmetric(vertical: 11),
                            ),
                          ),
                        ),
                      ]),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                GestureDetector(
                  onTap: _showScheduleSheet,
                  child: _surfaceCard(
                    child: Row(children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                            color: const Color(0xFFEEF4FF),
                            borderRadius: BorderRadius.circular(10)),
                        child: const Icon(Icons.calendar_month_outlined,
                            color: Color(0xFF0072DB), size: 20),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text('Ажиллах цагийн хуваарь:',
                            style: TextStyle(
                                fontSize: 14,
                                color: Colors.black87,
                                fontWeight: FontWeight.w500)),
                      ),
                      const Icon(Icons.arrow_forward_ios,
                          size: 14, color: Colors.black45),
                    ]),
                  ),
                ),
                const SizedBox(height: 12),
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => OrderDetailPage(
                        order: o,
                        onCancel: () {
                          Navigator.pop(context);
                          _cancelOrder();
                        },
                      ),
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                        color: const Color(0xFF0072DB),
                        borderRadius: BorderRadius.circular(14)),
                    child: Row(children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(10)),
                        child: const Icon(Icons.calendar_today,
                            color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Таны захиалга',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14)),
                            const SizedBox(height: 2),
                            Text('${o['carName']} · ${o['carType']}',
                                style: const TextStyle(
                                    color: Colors.white70, fontSize: 12)),
                            Text(
                                '${o['serviceName']} ( ${o['serviceType']} )',
                                style: const TextStyle(
                                    color: Colors.white70, fontSize: 12)),
                            const SizedBox(height: 2),
                            Text(o['dateTime'] ?? '',
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13)),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios,
                          color: Colors.white60, size: 14),
                    ]),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _surfaceCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2)),
        ],
      ),
      child: child,
    );
  }

  Widget _tag(String label, Color textColor, Color bgColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration:
          BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(20)),
      child: Text(label,
          style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: textColor)),
    );
  }
}

// ─────────────────────────────────────────────
// MAP PAINTER
// ─────────────────────────────────────────────
class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final grid = Paint()
      ..color = const Color(0xFFCDD8E0)
      ..strokeWidth = 0.8;
    for (double x = 0; x < size.width; x += 40) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    for (double y = 0; y < size.height; y += 40) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }
    final road1 = Paint()
      ..color = Colors.white
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(0, size.height * 0.45),
        Offset(size.width, size.height * 0.58), road1);
    canvas.drawLine(Offset(size.width * 0.38, 0),
        Offset(size.width * 0.48, size.height), road1);
    final road2 = Paint()
      ..color = Colors.white
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(0, size.height * 0.25),
        Offset(size.width * 0.5, size.height * 0.45), road2);
    canvas.drawLine(Offset(size.width * 0.5, size.height * 0.45),
        Offset(size.width, size.height * 0.35), road2);
  }

  @override
  bool shouldRepaint(_) => false;
}

// ─────────────────────────────────────────────
// ORDER DETAIL PAGE
// ─────────────────────────────────────────────
class OrderDetailPage extends StatelessWidget {
  final Map<String, dynamic> order;
  final VoidCallback onCancel;

  const OrderDetailPage(
      {super.key, required this.order, required this.onCancel});

  // ── CANCEL REASON BOTTOM SHEET ─────────────
  Future<void> _showCancelReasonSheet(BuildContext context) async {
    final reasons = [
      'Захиалга андуурч хийсэн',
      'Цаг амжихгүй',
      'Үнэ өндөр байна',
      'Өөр газар очно',
    ];

    String? selected;

    await showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Цуцлах шалтгаанаа сонгоно уу',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Таны санал бидэнд үйлчилгээг сайжруулахад\nтуслах болно.',
                      style:
                          TextStyle(fontSize: 13, color: Colors.grey, height: 1.5),
                    ),
                    const SizedBox(height: 20),
                    ...reasons.map((reason) {
                      final isSelected = selected == reason;
                      return GestureDetector(
                        onTap: () =>
                            setSheetState(() => selected = reason),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 14),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFFEEF4FF)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSelected
                                  ? const Color(0xFF0072DB)
                                  : Colors.grey.shade200,
                              width: isSelected ? 1.5 : 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 22,
                                height: 22,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: isSelected
                                        ? const Color(0xFF0072DB)
                                        : Colors.grey.shade400,
                                    width: 2,
                                  ),
                                  color: isSelected
                                      ? const Color(0xFF0072DB)
                                      : Colors.white,
                                ),
                                child: isSelected
                                    ? const Icon(Icons.check,
                                        color: Colors.white, size: 13)
                                    : null,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                reason,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: isSelected
                                      ? FontWeight.w600
                                      : FontWeight.normal,
                                  color: isSelected
                                      ? const Color(0xFF0072DB)
                                      : Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: selected == null
                            ? null
                            : () {
                                Navigator.pop(ctx);
                                onCancel();
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: selected == null
                              ? const Color(0xFF0072DB).withOpacity(0.4)
                              : const Color(0xFF0072DB),
                          disabledBackgroundColor:
                              const Color(0xFF0072DB).withOpacity(0.4),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'Илгээх',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leadingWidth: 60,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: CircleAvatar(
            backgroundColor: Colors.white,
            radius: 20,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(20)),
                child: const Icon(Icons.arrow_back_ios_rounded,
                    size: 16, color: Colors.black87),
              ),
            ),
          ),
        ),
        title: const Text('Захиалгын дэлгэрэнгүй',
            style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.bold)),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: Colors.grey.shade200),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                    color: const Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(30)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.check_circle,
                        color: Color(0xFF4CAF50), size: 18),
                    SizedBox(width: 8),
                    Text('Захиалга баталгаажлаа',
                        style: TextStyle(
                            color: Color(0xFF2E7D32),
                            fontWeight: FontWeight.w600,
                            fontSize: 14)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                          color: const Color(0xFFEEF4FF),
                          borderRadius: BorderRadius.circular(12)),
                      child: const Icon(Icons.local_car_wash,
                          color: Color(0xFF0072DB), size: 24),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(order['placeName'] ?? '',
                              style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87)),
                          const SizedBox(height: 3),
                          Text(order['placeAddress'] ?? '',
                              style: const TextStyle(
                                  fontSize: 12, color: Colors.grey)),
                        ],
                      ),
                    ),
                    Row(children: [
                      const Icon(Icons.star,
                          color: Color(0xFFFFC107), size: 15),
                      const SizedBox(width: 2),
                      Text(order['rating'].toString(),
                          style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87)),
                    ]),
                  ]),
                  const SizedBox(height: 14),
                  const Divider(height: 1, color: Color(0xFFEEEEEE)),
                  const SizedBox(height: 14),
                  _row(Icons.local_car_wash_outlined, 'Үйлчилгээ',
                      order['serviceName'] ?? ''),
                  const SizedBox(height: 10),
                  _row(Icons.location_on_outlined, 'Салбар',
                      order['serviceType'] ?? ''),
                ],
              ),
            ),
            const SizedBox(height: 12),
            _card(
              child: Column(children: [
                _row(Icons.calendar_today_outlined, 'Огноо цаг',
                    order['dateTime'] ?? ''),
                const SizedBox(height: 10),
                _row(
                    Icons.directions_car_outlined,
                    'Машин',
                    '${order['carName'] ?? ''}'
                    ' · ${order['carType'] ?? ''}'),
                if ((order['paymentMethod'] ?? '').isNotEmpty) ...[
                  const SizedBox(height: 10),
                  _row(Icons.payment_outlined, 'Төлбөр',
                      order['paymentMethod']),
                ],
              ]),
            ),
            const SizedBox(height: 12),
            _card(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Нийт төлбөр',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87)),
                  Text(order['price'] ?? '',
                      style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0072DB))),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // ── CANCEL BUTTON → opens reason sheet ──
            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton(
                onPressed: () => _showCancelReasonSheet(context),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFFE53935)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                child: const Text('Захиалга цуцлах',
                    style: TextStyle(
                        color: Color(0xFFE53935),
                        fontWeight: FontWeight.bold,
                        fontSize: 15)),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _card({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2)),
        ],
      ),
      child: child,
    );
  }

  Widget _row(IconData icon, String label, String value) {
    return Row(children: [
      Icon(icon, size: 18, color: const Color(0xFF0072DB)),
      const SizedBox(width: 10),
      Text('$label:',
          style: const TextStyle(fontSize: 13, color: Colors.grey)),
      Expanded(
        child: Text(value,
            textAlign: TextAlign.end,
            style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.black87)),
      ),
    ]);
  }
}