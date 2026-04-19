import 'package:flutter/material.dart';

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
    {'name': 'QPay', 'icon': 'assets/pay/qpay.png'},
    {'name': 'Khan', 'icon': 'assets/pay/khan.png'},
    {'name': 'TDB', 'icon': 'assets/pay/tdb.png'},
    {'name': 'M Bank', 'icon': 'assets/pay/mbank.png'},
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
                    size: 20, color: Colors.black),
              ),
            ),
          ),
        ),
        title: const Text(
          "Төлбөр",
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
                  Text(
                    widget.service['price'],
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0072DB),
                    ),
                  ),
                  const SizedBox(height: 20),

                  /// ORDER INFO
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
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(widget.place['name'],
                                  style: const TextStyle(
                                      color: Colors.white)),
                              Text(
                                  '${widget.date} ${widget.time}',
                                  style: const TextStyle(
                                      color: Colors.white)),
                              Text(widget.car['name'],
                                  style: const TextStyle(
                                      color: Colors.white70)),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// PAYMENT OPTIONS
                  GridView.builder(
                    shrinkWrap: true,
                    physics:
                        const NeverScrollableScrollPhysics(),
                    itemCount: _payments.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 2.2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemBuilder: (context, i) {
                      final item = _payments[i];
                      final selected = _selectedPayment == i;

                      return GestureDetector(
                        onTap: () =>
                            setState(() => _selectedPayment = i),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: selected
                                  ? const Color(0xFF0072DB)
                                  : Colors.grey.shade300,
                              width: selected ? 2 : 1,
                            ),
                          ),
                          child: Center(
                            child: Text(item['name']!),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),

          /// BUTTON
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: _selectedPayment == -1
                    ? Colors.grey
                    : const Color(0xFF0072DB),
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: _selectedPayment == -1
                  ? null
                  : () {
                      final method =
                          _payments[_selectedPayment]['name'];

                      if (method == 'QPay') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => QrPage(
                                amount:
                                    widget.service['price']),
                          ),
                        );
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                ProcessingPage(method: method!),
                          ),
                        );
                      }
                    },
              child: const Text('Төлөх'),
            ),
          )
        ],
      ),
    );
  }
}

class QrPage extends StatelessWidget {
  final String amount;

  const QrPage({super.key, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('QPay')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(amount,
              style: const TextStyle(fontSize: 28)),
          const SizedBox(height: 20),
          const Icon(Icons.qr_code, size: 150),

          ElevatedButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (_) => const SuccessPage()),
              );
            },
            child: const Text('Төлсөн'),
          )
        ],
      ),
    );
  }
}

class ProcessingPage extends StatefulWidget {
  final String method;

  const ProcessingPage({super.key, required this.method});

  @override
  State<ProcessingPage> createState() =>
      _ProcessingPageState();
}

class _ProcessingPageState extends State<ProcessingPage> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
            builder: (_) => const SuccessPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 20),
            Text('${widget.method} шалгаж байна...')
          ],
        ),
      ),
    );
  }
}

class SuccessPage extends StatelessWidget {
  const SuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle,
                color: Colors.green, size: 100),
            const SizedBox(height: 20),
            const Text('Амжилттай!'),

            ElevatedButton(
              onPressed: () {
                Navigator.popUntil(
                    context, (route) => route.isFirst);
              },
              child: const Text('Нүүр хуудас'),
            )
          ],
        ),
      ),
    );
  }
}