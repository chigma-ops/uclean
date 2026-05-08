import 'dart:io';
import 'package:flutter/material.dart';
import 'package:pro_car/addcar.dart';
import 'package:pro_car/photo_page.dart';

// ────────────────────────────────────────
// DATA
// ─────────────────────────────────────────────
const Map<String, List<String>> _brandModels = {
  'Toyota': ['Prius', 'Land Cruiser', 'Sai', 'Camry', 'RAV4', 'Hilux'],
  'BMW': ['3 Series', '5 Series', 'X5', 'X3', 'M3', 'M5'],
  'Nissan': ['Leaf', 'Altima', 'X-Trail', 'Patrol', 'Qashqai', 'Juke'],
  'Mercedes': ['C-Class', 'E-Class', 'S-Class', 'GLE', 'GLC', 'AMG GT'],
  'Hyundai': ['Sonata', 'Tucson', 'Santa Fe', 'i30', 'Elantra', 'Palisade'],
  'Kia': ['Sportage', 'Sorento', 'K5', 'Carnival', 'EV6', 'Stinger'],
  'Lexus': ['RX', 'NX', 'ES', 'LX', 'IS', 'GX'],
  'Honda': ['Civic', 'CR-V', 'Accord', 'HR-V', 'Pilot', 'Fit'],
  'Ford': ['F-150', 'Mustang', 'Explorer', 'Ranger', 'Bronco', 'Focus'],
  'Volkswagen': ['Golf', 'Passat', 'Tiguan', 'Touareg', 'Polo', 'ID.4'],
  'Audi': ['A3', 'A4', 'A5', 'A6', 'A7', 'Q5', 'Q7', 'Q8'],
};

const List<String> _colors = [
  'White', 'Black', 'Silver', 'Gray', 'Red',
  'Blue', 'Green', 'Yellow', 'Orange', 'Brown',
];

// ─────────────────────────────────────────────
// CAR PAGE
// ─────────────────────────────────────────────
class Car extends StatefulWidget {
  const Car({super.key});

  @override
  State<Car> createState() => _CarPageState();
}

class _CarPageState extends State<Car> {
  String? selectedBrand;
  String? selectedModel;
  String? selectedColor;
  String? selectedYear;

  final TextEditingController plateController = TextEditingController();
  List<String?> carImages = [null, null, null];

  final List<Map<String, String>> _imageSlots = [
    {'label': 'Урд', 'asset': 'assets/images/front.png'},
    {'label': 'Хажуу', 'asset': 'assets/images/Group (4).png'},
    {'label': 'Ард', 'asset': 'assets/images/Group (2).png'},
  ];

  // Generate years from 1990 to current year
  List<String> get _years {
    final current = DateTime.now().year;
    return List.generate(current - 1989, (i) => '${current - i}');
  }

  bool get _isFormValid =>
      selectedBrand != null &&
      selectedModel != null &&
      selectedColor != null &&
      selectedYear != null &&
      plateController.text.trim().isNotEmpty;

  void _openBrandSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _BrandPickerSheet(
        initialBrand: selectedBrand,
        initialModel: selectedModel,
        onConfirm: (brand, model) {
          setState(() {
            selectedBrand = brand;
            selectedModel = model;
          });
        },
      ),
    );
  }

  void _openColorSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _SimplePickerSheet(
        title: 'Өнгө сонгох',
        items: _colors,
        selected: selectedColor,
        onSelect: (v) => setState(() => selectedColor = v),
      ),
    );
  }

  void _openYearSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _SimplePickerSheet(
        title: 'Он сонгох',
        items: _years,
        selected: selectedYear,
        onSelect: (v) => setState(() => selectedYear = v),
      ),
    );
  }

  Future<void> _pickImage(int index) async {
    final path = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const PhotoPage()),
    );
    if (path != null && mounted) {
      setState(() => carImages[index] = path);
    }
  }

  void _submit() {
    if (!_isFormValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Бүх талбарыг бөглөнө үү'),
          backgroundColor: Colors.red.shade400,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      return;
    }

    Navigator.pop(
      context,
      CarEntry(
        brand: selectedBrand!,
        model: selectedModel!,
        plate: plateController.text.trim().toUpperCase(),
        color: selectedColor!,
        year: selectedYear!,
        images: List<String?>.from(carImages),
      ),
    );
  }

  @override
  void dispose() {
    plateController.dispose();
    super.dispose();
  }

  Widget _buildImage(String path, {BoxFit fit = BoxFit.cover}) {
    if (path.startsWith('assets/')) return Image.asset(path, fit: fit);
    return Image.file(File(path), fit: fit);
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
          'Машин нэмэх',
          style: TextStyle(
              color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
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
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── BRAND / MODEL ──
                  _fieldLabel('Брэнд загвар'),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: _openBrandSheet,
                    child: _fieldBox(
                      icon: Icons.directions_car_outlined,
                      text: selectedBrand != null
                          ? '$selectedBrand  ·  $selectedModel'
                          : 'Сонгох',
                      hasValue: selectedBrand != null,
                      trailing: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: selectedBrand != null
                            ? const Color(0xFF0072DB)
                            : Colors.grey.shade500,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ── PLATE ──
                  _fieldLabel('Улсын дугаар'),
                  const SizedBox(height: 8),
                  Container(
                    height: 55,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: plateController.text.isNotEmpty
                            ? const Color(0xFF0072DB)
                            : Colors.grey.shade300,
                        width: plateController.text.isNotEmpty ? 1.5 : 1,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        _iconBox(Icons.pin_outlined),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: plateController,
                            textCapitalization: TextCapitalization.characters,
                            onChanged: (_) => setState(() {}),
                            style: const TextStyle(
                                fontSize: 15, fontWeight: FontWeight.w600),
                            decoration: InputDecoration(
                              hintText: 'АА 0000',
                              hintStyle: TextStyle(
                                  color: Colors.grey.shade400,
                                  fontWeight: FontWeight.normal),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                        if (plateController.text.isNotEmpty)
                          GestureDetector(
                            onTap: () {
                              plateController.clear();
                              setState(() {});
                            },
                            child: Icon(Icons.cancel,
                                size: 18, color: Colors.grey.shade400),
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ── COLOR + YEAR (side by side) ──
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _fieldLabel('Өнгө'),
                            const SizedBox(height: 8),
                            GestureDetector(
                              onTap: _openColorSheet,
                              child: _fieldBox(
                                icon: Icons.palette_outlined,
                                text: selectedColor ?? 'Сонгох',
                                hasValue: selectedColor != null,
                                trailing: Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  color: selectedColor != null
                                      ? const Color(0xFF0072DB)
                                      : Colors.grey.shade500,
                                  size: 20,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _fieldLabel('Он'),
                            const SizedBox(height: 8),
                            GestureDetector(
                              onTap: _openYearSheet,
                              child: _fieldBox(
                                icon: Icons.calendar_today_outlined,
                                text: selectedYear ?? 'Сонгох',
                                hasValue: selectedYear != null,
                                trailing: Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  color: selectedYear != null
                                      ? const Color(0xFF0072DB)
                                      : Colors.grey.shade500,
                                  size: 20,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ── PHOTOS ──
                  _fieldLabel('Бодит зураг'),
                  const SizedBox(height: 4),
                  Text(
                    'Урд, хажуу, арын зургийг оруулна уу',
                    style:
                        TextStyle(fontSize: 12, color: Colors.grey.shade500),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: List.generate(3, (i) {
                      return Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(right: i < 2 ? 10 : 0),
                          child: _carImageBox(i),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),

          // ── SUBMIT BUTTON ──
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
            child: SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isFormValid
                      ? const Color(0xFF0072DB)
                      : Colors.grey.shade300,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                child: Text(
                  'Нэмэх',
                  style: TextStyle(
                    color:
                        _isFormValid ? Colors.white : Colors.grey.shade500,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _carImageBox(int index) {
    final imagePath = carImages[index];
    final hasImage = imagePath != null;
    final label = _imageSlots[index]['label']!;
    final asset = _imageSlots[index]['asset']!;

    return GestureDetector(
      onTap: () => _pickImage(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 90,
        decoration: BoxDecoration(
          border: Border.all(
            color:
                hasImage ? const Color(0xFF0072DB) : Colors.grey.shade300,
            width: hasImage ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(14),
          color: hasImage ? Colors.white : Colors.grey.shade50,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            children: [
              Positioned.fill(
                child: hasImage
                    ? _buildImage(imagePath)
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(asset,
                              height: 46, fit: BoxFit.contain),
                          const SizedBox(height: 4),
                          Text(label,
                              style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.grey.shade500)),
                        ],
                      ),
              ),
              if (hasImage)
                Positioned(
                  bottom: 6,
                  right: 6,
                  child: Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0072DB),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 4)
                      ],
                    ),
                    child: const Icon(Icons.edit,
                        size: 12, color: Colors.white),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Shared field box ──
  Widget _fieldBox({
    required IconData icon,
    required String text,
    required bool hasValue,
    required Widget trailing,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      height: 55,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        border: Border.all(
          color: hasValue ? const Color(0xFF0072DB) : Colors.grey.shade300,
          width: hasValue ? 1.5 : 1,
        ),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Row(
        children: [
          _iconBox(icon),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 15,
                color: hasValue ? Colors.black87 : Colors.grey.shade500,
                fontWeight:
                    hasValue ? FontWeight.w600 : FontWeight.normal,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          trailing,
        ],
      ),
    );
  }

  Widget _fieldLabel(String text) => Text(text,
      style: const TextStyle(
          fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black87));

  Widget _iconBox(IconData icon) => Container(
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          color: const Color(0xFFEEF4FF),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 18, color: const Color(0xFF0072DB)),
      );
}

// ─────────────────────────────────────────────
// SIMPLE PICKER SHEET  (Color / Year)
// ─────────────────────────────────────────────
class _SimplePickerSheet extends StatefulWidget {
  final String title;
  final List<String> items;
  final String? selected;
  final void Function(String) onSelect;

  const _SimplePickerSheet({
    required this.title,
    required this.items,
    required this.selected,
    required this.onSelect,
  });

  @override
  State<_SimplePickerSheet> createState() => _SimplePickerSheetState();
}

class _SimplePickerSheetState extends State<_SimplePickerSheet> {
  String? _picked;

  @override
  void initState() {
    super.initState();
    _picked = widget.selected;
  }

  @override
  Widget build(BuildContext context) {
    final bottomPad = MediaQuery.of(context).padding.bottom;
    return Container(
      height: MediaQuery.of(context).size.height * 0.55,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 12),
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2)),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(Icons.close,
                        size: 15, color: Colors.black87),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  widget.title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.separated(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              itemCount: widget.items.length,
              separatorBuilder: (_, __) => Divider(
                  height: 1, color: Colors.grey.shade100, indent: 50),
              itemBuilder: (_, i) {
                final item = widget.items[i];
                final sel = _picked == item;
                return InkWell(
                  onTap: () => setState(() => _picked = item),
                  borderRadius: BorderRadius.circular(10),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: sel
                                ? const Color(0xFFEEF4FF)
                                : Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(Icons.check,
                              size: 16,
                              color: sel
                                  ? const Color(0xFF0072DB)
                                  : Colors.transparent),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(item,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: sel
                                    ? FontWeight.w600
                                    : FontWeight.normal,
                                color: sel
                                    ? const Color(0xFF0072DB)
                                    : Colors.black87,
                              )),
                        ),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: 22,
                          height: 22,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: sel
                                  ? const Color(0xFF0072DB)
                                  : Colors.grey.shade400,
                              width: sel ? 0 : 1.5,
                            ),
                            color: sel
                                ? const Color(0xFF0072DB)
                                : Colors.transparent,
                          ),
                          child: sel
                              ? const Icon(Icons.check,
                                  size: 13, color: Colors.white)
                              : null,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, bottomPad + 16),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _picked != null
                    ? () {
                        widget.onSelect(_picked!);
                        Navigator.pop(context);
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _picked != null
                      ? const Color(0xFF0072DB)
                      : Colors.grey.shade300,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                child: Text(
                  'Сонгох',
                  style: TextStyle(
                    color: _picked != null
                        ? Colors.white
                        : Colors.grey.shade500,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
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

// ─────────────────────────────────────────────
// BRAND PICKER — BOTTOM SHEET (2-step)
// ─────────────────────────────────────────────
class _BrandPickerSheet extends StatefulWidget {
  final String? initialBrand;
  final String? initialModel;
  final void Function(String brand, String model) onConfirm;

  const _BrandPickerSheet({
    required this.onConfirm,
    this.initialBrand,
    this.initialModel,
  });

  @override
  State<_BrandPickerSheet> createState() => _BrandPickerSheetState();
}

class _BrandPickerSheetState extends State<_BrandPickerSheet> {
  int _step = 0;
  String? _brand;
  String? _model;
  final TextEditingController _searchCtrl = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    _brand = widget.initialBrand;
    _model = widget.initialModel;
    if (_brand != null) _step = 1;
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<String> get _filteredBrands {
    final q = _query.toLowerCase();
    return _brandModels.keys
        .where((b) => b.toLowerCase().contains(q))
        .toList();
  }

  List<String> get _filteredModels {
    if (_brand == null) return [];
    final q = _query.toLowerCase();
    return (_brandModels[_brand!] ?? [])
        .where((m) => m.toLowerCase().contains(q))
        .toList();
  }

  void _selectBrand(String brand) {
    setState(() {
      _brand = brand;
      _model = null;
      _step = 1;
      _query = '';
      _searchCtrl.clear();
    });
  }

  void _selectModel(String model) => setState(() => _model = model);

  void _back() {
    if (_step == 1) {
      setState(() {
        _step = 0;
        _model = null;
        _query = '';
        _searchCtrl.clear();
      });
    } else {
      Navigator.pop(context);
    }
  }

  void _confirm() {
    if (_brand != null && _model != null) {
      widget.onConfirm(_brand!, _model!);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isBrand = _step == 0;
    final bottomPad = MediaQuery.of(context).padding.bottom;

    return Container(
      height: MediaQuery.of(context).size.height * 0.78,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 12),
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2)),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                GestureDetector(
                  onTap: _back,
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      _step == 1 ? Icons.arrow_back_ios_rounded : Icons.close,
                      size: 15,
                      color: Colors.black87,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Row(
                    children: [
                      Text(
                        'Брэнд сонгох',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: isBrand
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color:
                              isBrand ? Colors.black87 : Colors.black38,
                        ),
                      ),
                      if (!isBrand) ...[
                        const SizedBox(width: 4),
                        const Icon(Icons.chevron_right,
                            size: 16, color: Colors.black38),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            _brand ?? '',
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                Text('${_step + 1}/2',
                    style: TextStyle(
                        color: Colors.grey.shade500, fontSize: 13)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 4,
                    decoration: BoxDecoration(
                        color: const Color(0xFF0072DB),
                        borderRadius: BorderRadius.circular(2)),
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: 4,
                    decoration: BoxDecoration(
                      color: !isBrand
                          ? const Color(0xFF0072DB)
                          : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              height: 46,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 12),
                  Icon(Icons.search,
                      color: Colors.grey.shade400, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _searchCtrl,
                      onChanged: (v) => setState(() => _query = v),
                      decoration: InputDecoration(
                        hintText: 'Хайх...',
                        hintStyle:
                            TextStyle(color: Colors.grey.shade400),
                        border: InputBorder.none,
                        isDense: true,
                      ),
                    ),
                  ),
                  if (_query.isNotEmpty)
                    GestureDetector(
                      onTap: () {
                        _searchCtrl.clear();
                        setState(() => _query = '');
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: Icon(Icons.cancel,
                            size: 18, color: Colors.grey.shade400),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              transitionBuilder: (child, anim) => SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0.06, 0),
                  end: Offset.zero,
                ).animate(CurvedAnimation(
                    parent: anim, curve: Curves.easeOut)),
                child: FadeTransition(opacity: anim, child: child),
              ),
              child: isBrand ? _brandList() : _modelList(),
            ),
          ),
          if (!isBrand)
            Padding(
              padding:
                  EdgeInsets.fromLTRB(16, 8, 16, bottomPad + 16),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _model != null ? _confirm : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _model != null
                        ? const Color(0xFF0072DB)
                        : Colors.grey.shade300,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  child: Text(
                    'Сонгох',
                    style: TextStyle(
                      color: _model != null
                          ? Colors.white
                          : Colors.grey.shade500,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _brandList() {
    final list = _filteredBrands;
    if (list.isEmpty) return _empty('Брэнд олдсонгүй');
    return ListView.separated(
      key: const ValueKey('brands'),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      itemCount: list.length,
      separatorBuilder: (_, __) =>
          Divider(height: 1, color: Colors.grey.shade100, indent: 56),
      itemBuilder: (_, i) {
        final b = list[i];
        return _Tile(
          label: b,
          isSelected: false,
          onTap: () => _selectBrand(b),
          trailing: Icon(Icons.chevron_right,
              size: 18, color: Colors.grey.shade400),
        );
      },
    );
  }

  Widget _modelList() {
    final list = _filteredModels;
    if (list.isEmpty) return _empty('Загвар олдсонгүй');
    return ListView.separated(
      key: ValueKey('models-$_brand'),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      itemCount: list.length,
      separatorBuilder: (_, __) =>
          Divider(height: 1, color: Colors.grey.shade100, indent: 56),
      itemBuilder: (_, i) {
        final m = list[i];
        final sel = _model == m;
        return _Tile(
          label: m,
          isSelected: sel,
          onTap: () => _selectModel(m),
          trailing: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: sel
                    ? const Color(0xFF0072DB)
                    : Colors.grey.shade400,
                width: sel ? 0 : 1.5,
              ),
              color: sel ? const Color(0xFF0072DB) : Colors.transparent,
            ),
            child: sel
                ? const Icon(Icons.check, size: 13, color: Colors.white)
                : null,
          ),
        );
      },
    );
  }

  Widget _empty(String msg) => Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.search_off, size: 48, color: Colors.grey.shade300),
          const SizedBox(height: 10),
          Text(msg,
              style:
                  TextStyle(color: Colors.grey.shade400, fontSize: 14)),
        ]),
      );
}

// ─────────────────────────────────────────────
// SHARED LIST TILE
// ─────────────────────────────────────────────
class _Tile extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final Widget trailing;

  const _Tile({
    required this.label,
    required this.isSelected,
    required this.onTap,
    required this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFFEEF4FF)
                    : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(Icons.directions_car_outlined,
                  size: 18,
                  color: isSelected
                      ? const Color(0xFF0072DB)
                      : Colors.grey.shade500),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(label,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: isSelected
                        ? FontWeight.w600
                        : FontWeight.normal,
                    color: isSelected
                        ? const Color(0xFF0072DB)
                        : Colors.black87,
                  )),
            ),
            trailing,
          ],
        ),
      ),
    );
  }
}