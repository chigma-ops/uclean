import 'package:flutter/material.dart';
import 'appointment.dart';

class BookingPage extends StatefulWidget {
  final Map<String, dynamic> place;

  const BookingPage({super.key, required this.place});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  int _selectedService = 0;

  final List<Map<String, dynamic>> _services = [
    {
      'title': 'Гадна угаалга',
      'desc': 'Гадна талыг цэвэрлэж өнгөлгөө хийнэ.',
      'price': '20,000 ₮',
    },
    {
      'title': 'Бүтэн угаалга',
      'desc': 'Гадна тал болон салон цэвэрлэж өнгөлгөө хийнэ.',
      'price': '40,000 ₮',
    },
    {
      'title': 'Чэнж угаалга',
      'desc': 'Машиний бүх детал цэвэрлэж шал, тааз, суудлыг уураар цэвэрлэнэ.',
      'price': '120,000 ₮',
    },
    {
      'title': 'Полировка',
      'desc': 'Машины гадна бодис ашиглан дрилээр өнгөлнэ.',
      'price': '60,000 ₮',
    },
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
          padding: const EdgeInsets.only(left: 16),
          child: CircleAvatar(
            radius: 20,
            backgroundColor: Colors.white,
            child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(50),
                color: Colors.white,
              ),
              child: const Icon(
                Icons.arrow_back_ios_rounded,
                size: 16,
                color: Colors.black,
              ),
            ),
          ),
          )
        ),
        title: Text(
          widget.place['name'],
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: Colors.grey.shade200),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── HERO IMAGE ──────────────────────────────
                  SizedBox(
                    width: double.infinity,
                    height: 180,
                    child: Image.asset(
                      "assets/images/car.jpg",
                      fit: BoxFit.cover,
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ── INFO CARD ───────────────────────────
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: Colors.grey.shade200),
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.04),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  // Logo
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.asset(
                                      "assets/images/car_wash.png",
                                      width: 48,
                                      height: 48,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              widget.place['name'],
                                              style: const TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 6,
                                                      vertical: 3),
                                              decoration: BoxDecoration(
                                                color: Colors.amber.shade100,
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                              child: Row(
                                                children: [
                                                  const Icon(Icons.star,
                                                      size: 13,
                                                      color: Colors.orange),
                                                  const SizedBox(width: 2),
                                                  Text(
                                                    '${widget.place['rating']}',
                                                    style: const TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.bold),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          children: [
                                            const Icon(
                                                Icons.location_on_outlined,
                                                size: 13,
                                                color: Colors.black45),
                                            const SizedBox(width: 2),
                                            Text(
                                              widget.place['address'],
                                              style: const TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.black45),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 10),

                              // Tags
                              Wrap(
                                spacing: 6,
                                runSpacing: 6,
                                children: [
                                  _tag(
                                    '● ${widget.place['isOpen'] ? 'Open' : 'Closed'} ${widget.place['hours']}',
                                    widget.place['isOpen']
                                        ? const Color(0xFFE6F9F0)
                                        : const Color(0xFFFFEEEE),
                                    widget.place['isOpen']
                                        ? const Color(0xFF34C759)
                                        : Colors.redAccent,
                                  ),
                                  _tag('🔊 ${widget.place['distance']}',
                                      const Color(0xFFFFF8E1), Colors.orange),
                                  _tag('🖥 ${widget.place['price']}',
                                      const Color(0xFFE8F0FE),
                                      const Color(0xFF0072DB)),
                                ],
                              ),

                              const SizedBox(height: 12),

                              // Call & Location buttons
                              Row(
                                children: [
                                  Expanded(
                                    child: OutlinedButton.icon(
                                      onPressed: () {},
                                      icon: const Icon(Icons.phone_outlined,
                                          size: 16,
                                          color: Color(0xFF0072DB)),
                                      label: const Text(
                                        'Залгах',
                                        style: TextStyle(
                                          color: Color(0xFF0072DB),
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      style: OutlinedButton.styleFrom(
                                        side: const BorderSide(
                                            color: Color(0xFF0072DB)),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 10),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: ElevatedButton.icon(
                                      onPressed: () {},
                                      icon: const Icon(
                                          Icons.location_on_outlined,
                                          size: 16,
                                          color: Colors.white),
                                      label: const Text(
                                        'Байрлал',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            const Color(0xFF0072DB),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 10),
                                        elevation: 0,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 14),

                        // ── SCHEDULE ROW ────────────────────────
                        GestureDetector(
                          onTap: () => _showSchedule(context),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Colors.grey.shade200),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.access_time_outlined,
                                    size: 20, color: Colors.black54),
                                const SizedBox(width: 10),
                                const Expanded(
                                  child: Text(
                                    'Ажиллах цагын хуваарь:',
                                    style: TextStyle(
                                        fontSize: 14, color: Colors.black87),
                                  ),
                                ),
                                const Icon(Icons.chevron_right,
                                    color: Colors.black45),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 14),

                        // ── SERVICE LIST ────────────────────────
                        ..._services.asMap().entries.map((entry) {
                          final i = entry.key;
                          final s = entry.value;
                          final isSelected = _selectedService == i;
                          return GestureDetector(
                            onTap: () =>
                                setState(() => _selectedService = i),
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 10),
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                  color: isSelected
                                      ? const Color(0xFF0072DB)
                                      : Colors.grey.shade200,
                                  width: isSelected ? 1.5 : 1,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          s['title'],
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black87,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          s['desc'],
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: Colors.black45,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          'Төлбөр: ${s['price']}',
                                          style: const TextStyle(
                                            fontSize: 13,
                                            color: Color(0xFF0072DB),
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Radio<int>(
                                    value: i,
                                    groupValue: _selectedService,
                                    onChanged: (v) => setState(
                                        () => _selectedService = v!),
                                    activeColor: const Color(0xFF0072DB),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),

                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── BOTTOM BUTTON ───────────────────────────
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0072DB),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AppointmentPage(
                        place: widget.place,
                        service: _services[_selectedService],
                      ),
                    ),
                  );
                },
                child: const Text(
                  'Цаг захиалах',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSchedule(BuildContext context) {
    final List<Map<String, String>> schedule = [
      {'day': 'Даваа', 'time': 'Амарна'},
      {'day': 'Мягмар', 'time': '10:00 - 22:00'},
      {'day': 'Лхагва', 'time': '10:00 - 22:00'},
      {'day': 'Пүрэв', 'time': '10:00 - 22:00'},
      {'day': 'Баасан', 'time': '10:00 - 22:00'},
      {'day': 'Бямба', 'time': '10:00 - 22:00'},
      {'day': 'Ням', 'time': '10:00 - 22:00'},
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Drag handle
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 16),
                // Schedule list
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade200),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: schedule.asMap().entries.map((entry) {
                      final i = entry.key;
                      final item = entry.value;
                      final isLast = i == schedule.length - 1;
                      final isClosed = item['time'] == 'Амарна';
                      return Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 14),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.access_time_outlined,
                                  size: 20,
                                  color: Colors.black54,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    item['day']!,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ),
                                Text(
                                  item['time']!,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: isClosed
                                        ? Colors.redAccent
                                        : Colors.black87,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (!isLast)
                            Divider(
                              height: 1,
                              color: Colors.grey.shade200,
                              indent: 16,
                              endIndent: 16,
                            ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _tag(String label, Color bg, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          color: textColor,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}