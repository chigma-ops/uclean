import 'package:flutter/material.dart';
import 'package:pro_car/payment_page.dart';

class AppointmentPage extends StatefulWidget {
  final Map<String, dynamic> place;
  final Map<String, dynamic> service;

  const AppointmentPage({
    super.key,
    required this.place,
    required this.service,
  });
  @override
  State<AppointmentPage> createState() => _AppointmentPageState();
}
class _AppointmentPageState extends State<AppointmentPage> {
  int _selectedCar = -1;
  int _selectedDay = 0;
  int _selectedTime = 1;
  DateTime? _customDate;
  Future<void> _pickCustomDate() async {
  final now = DateTime.now();

  final picked = await showDatePicker(
    context: context,
    initialDate: now,
    firstDate: now,
    lastDate: DateTime(now.year + 1),
    builder: (context, child) {
      return Theme(
        data: ThemeData.light().copyWith(
          colorScheme: const ColorScheme.light(
            primary: Color(0xFF0072DB),
          ),
        ),
        child: child!,
      );
    },
  );

  if (picked != null) {
    setState(() {
      _customDate = picked;

      // Update last item dynamically
      _days[_days.length - 1] = {
        'label': 'Сонгосон',
        'date':
            '${picked.year}/${picked.month.toString().padLeft(2, '0')}/${picked.day.toString().padLeft(2, '0')}',
      };

      _selectedDay = _days.length - 1;
    });
  }
}
  String _selectedBranch = 'Зайсан салбар';

  final List<Map<String, dynamic>> _cars = [
    {'name': 'Ford Mustang', 'plate': 'UB-1399', 'color': 'Silver', 'year': '2024', 'image': 'assets/images/car.jpg'},
    {'name': 'BMW M3', 'plate': 'UB-1399', 'color': 'Silver', 'year': '2024', 'image': 'assets/images/car.jpg'},
    {'name': 'Audi A7', 'plate': 'UB-1399', 'color': 'Silver', 'year': '2024', 'image': 'assets/images/car.jpg'},
  ];

  final List<Map<String, String>> _days = [
    {'label': 'Өнөөдөр', 'date': '2026/03/17'},
    {'label': 'Маргааш', 'date': '2026/03/18'},
    {'label': 'Өдөр сонгох', 'date': '2026/03/18'},
  ];

  final List<String> _times = [
    '10:00',
    '12:00',
    '14:00',
    '16:00',
  ];

  final List<String> _branches = [
    'Яармаг салбар',
    'Цайз салбар',
    'Хороолол салбар',
  ];

  void _showBranchSheet() {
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
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade200),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: _branches.asMap().entries.map((entry) {
                      final i = entry.key;
                      final branch = entry.value;
                      final isLast = i == _branches.length - 1;
                      final isSelected = _selectedBranch == branch;
                      return Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() => _selectedBranch = branch);
                              Navigator.pop(context);
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 16),
                              child: Row(
                                children: [
                                  const Icon(Icons.garage_outlined,
                                      size: 22, color: Colors.black54),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Text(
                                      branch,
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: isSelected
                                            ? const Color(0xFF0072DB)
                                            : Colors.black87,
                                        fontWeight: isSelected
                                            ? FontWeight.w600
                                            : FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                  Radio<String>(
                                    value: branch,
                                    groupValue: _selectedBranch,
                                    onChanged: (v) {
                                      setState(() => _selectedBranch = v!);
                                      Navigator.pop(context);
                                    },
                                    activeColor: const Color(0xFF0072DB),
                                  ),
                                ],
                              ),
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
                    size: 20, color: Colors.black),
              ),
            ),
          ),
        ),
        title: const Text(
          "Цаг захиалах",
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
            child: SingleChildScrollView(
              // ✅ Vertical only, no horizontal interference
              physics: const ClampingScrollPhysics(),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // ── SELECTED SERVICE CARD ──────────────────
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      border: Border.all(color: Colors.grey.shade200),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.service['title'],
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                widget.service['desc'],
                                style: const TextStyle(
                                    fontSize: 12, color: Colors.black45),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Төлбөр: ${widget.service['price']}',
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF0072DB),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.check_circle,
                            color: Color(0xFF34C759), size: 24),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ── BRANCH SELECTOR ────────────────────────
                  const Text(
                    'Салбар сонгох',
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.black54),
                  ),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: _showBranchSheet,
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
                          const Icon(Icons.garage_outlined,
                              size: 20, color: Colors.black45),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              _selectedBranch,
                              style: const TextStyle(
                                  fontSize: 14, color: Colors.black87),
                            ),
                          ),
                          const Icon(Icons.keyboard_arrow_down,
                              color: Colors.black45),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ── CAR SELECTOR ───────────────────────────
                  const Text(
                    'Машин сонгох',
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.black54),
                  ),
                  const SizedBox(height: 8),

                  ..._cars.asMap().entries.map((entry) {
                    final i = entry.key;
                    final car = entry.value;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedCar = i),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(
                            color: _selectedCar == i
                                ? const Color(0xFF0072DB)
                                : Colors.grey.shade200,
                            width: _selectedCar == i ? 1.5 : 1,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.asset(
                                car['image'],
                                width: 52,
                                height: 52,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    car['name'],
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${car['plate']}  ·  ${car['color']}  ·  ${car['year']}',
                                    style: const TextStyle(
                                        fontSize: 12, color: Colors.black45),
                                  ),
                                ],
                              ),
                            ),
                            Radio<int>(
                              value: i,
                              groupValue: _selectedCar,
                              onChanged: (v) =>
                                  setState(() => _selectedCar = v!),
                              activeColor: const Color(0xFF0072DB),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),

                  // ── ADD NEW CAR ────────────────────────────
                  GestureDetector(
                    onTap: () {},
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
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.black26),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.add,
                                size: 18, color: Colors.black54),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Text(
                              'Машин шинээр бүртгэх',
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

                  const SizedBox(height: 20),

                  // ── DAY SELECTOR ───────────────────────────
                  const Text(
                    'Өдөр сонгох',
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.black54),
                  ),
                  const SizedBox(height: 8),

                  // ✅ Fixed height ListView for horizontal scroll — won't conflict with vertical
                  SizedBox(
                    height: 60,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      physics: const ClampingScrollPhysics(),
                      itemCount: _days.length,
                      itemBuilder: (context, i) {
                        final day = _days[i];
                        final isSelected = _selectedDay == i;
                        final isLast = i == _days.length - 1;
                        return GestureDetector(
                          onTap: () {
  if (i == _days.length - 1) {
    _pickCustomDate(); 
  } else {
    setState(() => _selectedDay = i);
  }
},
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? const Color(0xFF0072DB)
                                  : Colors.white,
                              border: Border.all(
                                color: isSelected
                                    ? const Color(0xFF0072DB)
                                    : Colors.grey.shade200,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.center,
                                  children: [
                                  Text(
  day['label']!,
  style: TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: isSelected ? Colors.white : Colors.black87,
  ),
),
                                    Text(
                                      day['date']!,
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: isSelected
                                            ? Colors.white70
                                            : Colors.black45,
                                      ),
                                    ),
                                  ],
                                ),
                                if (isLast) ...[
                                  const SizedBox(width: 4),
                                  Icon(
                                    Icons.keyboard_arrow_down,
                                    size: 16,
                                    color: isSelected
                                        ? Colors.white
                                        : Colors.black45,
                                  ),
                                ],
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ── TIME SELECTOR ──────────────────────────
               const Text(
  'Цаг товлох',
  style: TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: Colors.black54,
  ),
),
const SizedBox(height: 8),

SizedBox(
  height: 44,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    primary: false,
    physics: const BouncingScrollPhysics(),
    itemCount: _times.length,
    itemBuilder: (context, i) {
      final isSelected = _selectedTime == i;

      return GestureDetector(
        onTap: () => setState(() => _selectedTime = i),
        child: Container(
          margin: const EdgeInsets.only(right: 8),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF0072DB) : Colors.white,
            border: Border.all(
              color: isSelected
                  ? const Color(0xFF0072DB)
                  : Colors.grey.shade200,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              _times[i],
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.white : Colors.black87,
              ),
            ),
          ),
        ),
      );
    },
  ),
),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),

          // ── BOTTOM BUTTON ──────────────────────────────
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
  if (_selectedCar == -1) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Машин сонгоно уу')),
    );
    return;
  }

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => PaymentPage(
        place: widget.place,
        service: widget.service,
        date: _days[_selectedDay]['date']!,
        time: _times[_selectedTime],
        car: _cars[_selectedCar],
      ),
    ),
  );
},
                child: const Text(
                  'Захиалга баталгаажуулах',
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
}