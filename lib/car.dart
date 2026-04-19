import 'dart:io';
import 'package:flutter/material.dart';
import 'package:pro_car/photo_page.dart';

class Car extends StatefulWidget {
  const Car({super.key});

  @override
  State<Car> createState() => _CarPageState();
}

class _CarPageState extends State<Car> {
  String? selectedCar;
  final TextEditingController plateController = TextEditingController();

  /// ✅ 3 car image slots
  List<String?> carImages = [
    null,
    null,
    null,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      /// 🔹 APP BAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Машин нэмэх",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      /// 🔹 BODY
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text("Брэнд загвар"),
            const SizedBox(height: 8),

            Container(
              height: 55,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: _boxDecoration(),
              child: Row(
                children: [
                  _iconBox(),
                  const SizedBox(width: 10),
                  Text(selectedCar ?? "Сонгох"),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Text("Улсын дугаар"),
            const SizedBox(height: 8),

            Container(
              height: 55,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: _boxDecoration(),
              child: Row(
                children: [
                  _iconBox(),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: plateController,
                      decoration: const InputDecoration(
                        hintText: "AAA 0000",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Text("Бодит зураг"),
            const SizedBox(height: 10),

            /// 🔹 CAR IMAGES
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _carImageBox(0, "assets/images/front.png"),
                _carImageBox(1, "assets/images/Group (4).png"),
                _carImageBox(2, "assets/images/Group (2).png"),
              ],
            ),

            const Spacer(),

            /// 🔹 BUTTON
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  print("Car Added");
                  print("Plate: ${plateController.text}");
                  print("Images: $carImages");
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text("Нэмэх"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 IMAGE BOX
  Widget _carImageBox(int index, String defaultImage) {
    return GestureDetector(
      onTap: () async {
        final selectedImage = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const PhotoPage(),
          ),
        );

        if (selectedImage != null) {
          setState(() {
            carImages[index] = selectedImage;
          });
        }
      },
      child: Container(
        width: 100,
height: 80,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: carImages[index] != null
              ? Image.file(
                  File(carImages[index]!),
                  fit: BoxFit.cover,
                )
              : Image.asset(
                  defaultImage,
                  fit: BoxFit.contain,
                ),
        ),
      ),
    );
  }

  /// 🔹 ICON BOX
  Widget _iconBox() {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Icon(Icons.directions_car, size: 18),
    );
  }

  /// 🔹 DECORATION
  BoxDecoration _boxDecoration() {
    return BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(12),
    );
  }
}