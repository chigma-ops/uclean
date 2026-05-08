import 'dart:io';
import 'package:flutter/material.dart';
import 'package:pro_car/car.dart';

// ─────────────────────────────────────────────
// MODEL
// ─────────────────────────────────────────────
class CarEntry {
  final String brand;
  final String model;
  final String plate;
  final List<String?> images;

  const CarEntry({
    required this.brand,
    required this.model,
    required this.plate,
    required this.images,
  });
}

// ─────────────────────────────────────────────
// GLOBAL CAR STORE
// ─────────────────────────────────────────────
class CarStore {
  CarStore._();
  static final List<CarEntry> cars = [];
}

// ─────────────────────────────────────────────
// ADDCAR PAGE
// ─────────────────────────────────────────────
class Addcar extends StatefulWidget {
  const Addcar({super.key});

  @override
  State<Addcar> createState() => _AddcarState();
}

class _AddcarState extends State<Addcar> {
  
  // ── Navigate to Car page and wait for result ──
  Future<void> _goToAddCar() async {
    final result = await Navigator.push<CarEntry>(
      context,
      MaterialPageRoute(builder: (_) => const Car()),
    );
    if (result != null && mounted) {
      setState(() => CarStore.cars.add(result));
    }
  }

  // ── DELETE FUNCTION (Your Original Logic Preserved) ──
  void _deleteCar(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Устгахдаа итгэлтэй байна уу?',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Text(
          '${CarStore.cars[index].brand} ${CarStore.cars[index].model} '
          '(${CarStore.cars[index].plate}) устгагдана.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Болих', style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () {
              // We wrap the removal in setState to trigger a UI rebuild
              setState(() {
                CarStore.cars.removeAt(index);
              });
              Navigator.pop(context);
              
              // Optional: Logic improvement - Show a brief confirmation snackbar
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Амжилттай устгагдлаа'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: const Text('Устгах',
                style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const double horizontalPadding = 24;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leadingWidth: 60,
        leading: Padding(
          padding: const EdgeInsets.only(left: horizontalPadding),
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Center(
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: const Icon(Icons.arrow_back_ios_rounded,
                    size: 16, color: Colors.black),
              ),
            ),
          ),
        ),
        title: const Text(
          'Миний машин',
          style: TextStyle(
              color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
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
          // ── ADD BUTTON ─────────────────────
          Padding(
            padding: const EdgeInsets.all(horizontalPadding),
            child: GestureDetector(
              onTap: _goToAddCar,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                width: double.infinity,
                height: 60,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Icon(Icons.add_circle_outline_rounded),
                    ),
                    const Text('Машин шинээр бүртгэх', 
                      style: TextStyle(fontWeight: FontWeight.w500)),
                    const Icon(Icons.arrow_circle_right_sharp),
                  ],
                ),
              ),
            ),
          ),

          // ── CAR LIST ───────────────────────
          Expanded(
            child: CarStore.cars.isEmpty
                ? _emptyState()
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                    itemCount: CarStore.cars.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (_, i) => _CarCard(
                      car: CarStore.cars[i],
                      onDelete: () => _deleteCar(i),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _emptyState() => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.directions_car_outlined,
                size: 64, color: Colors.grey.shade300),
            const SizedBox(height: 12),
            Text(
              'Машин бүртгэгдээгүй байна',
              style: TextStyle(color: Colors.grey.shade400, fontSize: 14),
            ),
          ],
        ),
      );
}

// ─────────────────────────────────────────────
// CAR CARD WIDGET
// ─────────────────────────────────────────────
class _CarCard extends StatelessWidget {
  final CarEntry car;
  final VoidCallback onDelete;

  const _CarCard({required this.car, required this.onDelete});

  Widget _img(String? path) {
    if (path == null) {
      return Container(
        color: Colors.grey.shade100,
        child: Icon(Icons.image_not_supported_outlined,
            color: Colors.grey.shade300),
      );
    }
    if (path.startsWith('assets/')) return Image.asset(path, fit: BoxFit.cover);
    return Image.file(File(path), fit: BoxFit.cover);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── THUMBNAIL ROW ─────────────────
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(15)),
            child: SizedBox(
              height: 100,
              child: Row(
                children: List.generate(3, (i) {
                  return Expanded(
                    child: Container(
                      decoration: i > 0
                          ? BoxDecoration(
                              border: Border(
                                left: BorderSide(
                                    color: Colors.grey.shade200, width: 1),
                              ),
                            )
                          : null,
                      child: i < car.images.length ? _img(car.images[i]) : _img(null),
                    ),
                  );
                }),
              ),
            ),
          ),

          // ── INFO ROW ──────────────────────
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEEF4FF),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.directions_car_outlined,
                      size: 20, color: Color(0xFF0072DB)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${car.brand}  ·  ${car.model}',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Colors.black87),
                      ),
                      const SizedBox(height: 2),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          car.plate.toUpperCase(),
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: onDelete,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(Icons.delete_outline,
                        size: 18, color: Colors.red.shade400),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}