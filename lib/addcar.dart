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
  final String color;
  final String year;
  final List<String?> images;

  const CarEntry({
    required this.brand,
    required this.model,
    required this.plate,
    required this.color,
    required this.year,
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
  Future<void> _goToAddCar() async {
    final result = await Navigator.push<CarEntry>(
      context,
      MaterialPageRoute(builder: (_) => const Car()),
    );
    if (result != null && mounted) {
      setState(() => CarStore.cars.add(result));
    }
  }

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
              setState(() => CarStore.cars.removeAt(index));
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Амжилттай устгагдлаа'),
                  duration: const Duration(seconds: 2),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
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
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leadingWidth: 60,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Center(
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(Icons.arrow_back_ios_rounded,
                    size: 15, color: Colors.black87),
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
          child: Container(height: 1, color: Colors.grey.shade200),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade200),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ── CAR LIST ──
              if (CarStore.cars.isNotEmpty)
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  itemCount: CarStore.cars.length,
                  separatorBuilder: (_, __) => Divider(
                    height: 1,
                    color: Colors.grey.shade200,
                    indent: 16,
                    endIndent: 16,
                  ),
                  itemBuilder: (_, i) => _CarRow(
                    car: CarStore.cars[i],
                    isFirst: i == 0,
                    isLast: i == CarStore.cars.length - 1 &&
                        CarStore.cars.isNotEmpty,
                    onDelete: () => _deleteCar(i),
                    onTap: () {
                      // Navigate to car detail / edit if needed
                    },
                  ),
                ),

              // ── DIVIDER between list and add row ──
              if (CarStore.cars.isNotEmpty)
                Divider(
                    height: 1,
                    color: Colors.grey.shade200,
                    indent: 16,
                    endIndent: 16),

              // ── ADD ROW ──
              _AddCarRow(
                onTap: _goToAddCar,
                isOnlyItem: CarStore.cars.isEmpty,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// CAR ROW  (matches image style)
// ─────────────────────────────────────────────
class _CarRow extends StatelessWidget {
  final CarEntry car;
  final bool isFirst;
  final bool isLast;
  final VoidCallback onDelete;
  final VoidCallback onTap;

  const _CarRow({
    required this.car,
    required this.isFirst,
    required this.isLast,
    required this.onDelete,
    required this.onTap,
  });

  Widget _thumbnail() {
    final path = car.images.isNotEmpty ? car.images[0] : null;
    if (path == null) {
      return Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(Icons.directions_car_outlined,
            color: Colors.grey.shade400, size: 26),
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: SizedBox(
        width: 52,
        height: 52,
        child: path.startsWith('assets/')
            ? Image.asset(path, fit: BoxFit.cover)
            : Image.file(File(path), fit: BoxFit.cover),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Round top corners only for first item, bottom for last
    final radius = BorderRadius.only(
      topLeft: isFirst ? const Radius.circular(16) : Radius.zero,
      topRight: isFirst ? const Radius.circular(16) : Radius.zero,
    );

    return GestureDetector(
      onTap: onTap,
      onLongPress: onDelete,
      child: Container(
        decoration: BoxDecoration(borderRadius: radius),
        child: Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              // Thumbnail
              _thumbnail(),
              const SizedBox(width: 14),
              // Text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${car.brand} ${car.model}',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${car.plate}  -  ${car.color}  -  ${car.year}',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
              ),
              // Chevron
              Icon(Icons.chevron_right,
              
                  color: Colors.grey.shade400, size: 22),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// ADD CAR ROW  (bottom row with + icon)
// ─────────────────────────────────────────────
class _AddCarRow extends StatelessWidget {
  final VoidCallback onTap;
  final bool isOnlyItem;

  const _AddCarRow({required this.onTap, required this.isOnlyItem});

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.only(
      topLeft: isOnlyItem ? const Radius.circular(16) : Radius.zero,
      topRight: isOnlyItem ? const Radius.circular(16) : Radius.zero,
      bottomLeft: const Radius.circular(16),
      bottomRight: const Radius.circular(16),
    );

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(borderRadius: radius),
        padding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        child: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.add,
                  color: Colors.grey.shade600, size: 26),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                'Машин шинээр бүртгэх',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade700,
                ),
              ),
            ),
            Icon(Icons.chevron_right,
                color: Colors.grey.shade400, size: 22),
          ],
        ),
      ),
    );
  }
}