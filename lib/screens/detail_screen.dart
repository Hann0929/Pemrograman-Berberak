import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/cart_data.dart';
import '../models/part_model.dart';

class DetailScreen extends StatelessWidget {
  final PartModel item;

  const DetailScreen({super.key, required this.item});

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'cvt & pulley':
        return Icons.settings;
      case 'shockbreaker':
        return Icons.linear_scale;
      case 'velg & ban':
        return Icons.tire_repair;
      case 'pengereman':
        return Icons.disc_full;
      case 'knalpot':
        return Icons.air;
      default:
        return Icons.two_wheeler;
    }
  }

  Widget _buildFallbackPreview() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0x1A38BDF8),
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFF38BDF8), width: 1.2),
          ),
          child: Icon(
            _getCategoryIcon(item.category),
            size: 64,
            color: const Color(0xFF38BDF8),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Preview Part Modifikasi',
          style: TextStyle(color: Color(0xFF94A3B8), fontSize: 13),
        ),
      ],
    );
  }

  void _showOrderSheet(BuildContext context) {
    final String pesanWa =
        'Halo JooStore, saya mau tanya part ini:\n'
        '• Nama: ${item.name}\n'
        '• Kode: ${item.partNumber}\n'
        '• Harga: ${item.price}\n'
        'Apakah stoknya masih ready?';

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0F1D32),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        side: BorderSide(color: Color(0xFF253B5E), width: 1.2),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF334155),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const Text(
                'Format Pesan WhatsApp',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Salin format di bawah ini untuk langsung dikirim ke WhatsApp toko:',
                style: TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
              ),
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF060D1A),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFF2563EB)),
                ),
                child: Text(
                  pesanWa,
                  style: const TextStyle(
                    color: Color(0xFFE2E8F0),
                    fontSize: 13,
                    height: 1.45,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF16A34A),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: pesanWa));
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        backgroundColor: Color(0xFF162844),
                        content: Text(
                          'Format pesan disalin! Tinggal paste di WhatsApp.',
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.copy_rounded),
                  label: const Text(
                    'Salin Format Chat',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _handleAddToCart(BuildContext context) {
    final added = addToCart(item);
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: added
            ? const Color(0xFF162844)
            : const Color(0xFF991B1B),
        content: Text(
          added
              ? '${item.name} ditambahkan ke keranjang'
              : 'Jumlah di keranjang sudah mencapai batas stok',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isAvailable = item.stock > 0;
    const List<String> compatibleMotors = [
      'Beat Karbu',
      'Beat FI / ESP',
      'Beat Deluxe',
      'Scoopy',
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF060D1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B182E),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Detail Part Modifikasi',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0B182E), Color(0xFF060D1A)],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Area Preview Foto Part Neon
              Container(
                height: 220,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF162844), Color(0xFF0C172A)],
                  ),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: const Color(0xFF2563EB),
                    width: 1.4,
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x330284C7),
                      blurRadius: 14,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16.5),
                  child: item.imagePath.isNotEmpty
                      ? Image.asset(
                          item.imagePath,
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return _buildFallbackPreview();
                          },
                        )
                      : _buildFallbackPreview(),
                ),
              ),
              const SizedBox(height: 20),

              // Badge Kategori & Status Stok
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF132238),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFF38BDF8)),
                    ),
                    child: Text(
                      item.category,
                      style: const TextStyle(
                        color: Color(0xFF38BDF8),
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: isAvailable
                          ? const Color(0xFF15803D)
                          : const Color(0xFF991B1B),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isAvailable
                              ? Icons.check_circle
                              : Icons.error_outline,
                          size: 14,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          isAvailable
                              ? 'Stok Tersedia: ${item.stock}'
                              : 'Stok Habis',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // Nama, Kode Part & Harga
              Text(
                item.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  height: 1.25,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.sell, size: 15, color: Color(0xFF94A3B8)),
                  const SizedBox(width: 6),
                  Text(
                    'Kode Part: ${item.partNumber}',
                    style: const TextStyle(
                      color: Color(0xFF94A3B8),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                item.price,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFFACC15),
                ),
              ),
              const Divider(height: 32, color: Color(0xFF1E293B)),

              // Spesifikasi Kesesuaian Motor (PNP)
              const Text(
                'Kesesuaian Motor (PNP):',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: compatibleMotors.map((motor) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF132238),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFF253B5E)),
                    ),
                    child: Text(
                      motor,
                      style: const TextStyle(
                        color: Color(0xFFE2E8F0),
                        fontSize: 13,
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),

              // Informasi Lokasi Rak Gudang
              const Text(
                'Lokasi Rak Gudang:',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF132238),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFF253B5E)),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.inventory_2_outlined,
                      size: 20,
                      color: Color(0xFF38BDF8),
                    ),
                    SizedBox(width: 10),
                    Text(
                      'Rak A-02 (Sektor Variasi & CVT)',
                      style: TextStyle(color: Color(0xFFE2E8F0), fontSize: 14),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
          decoration: const BoxDecoration(
            color: Color(0xFF060D1A),
            border: Border(top: BorderSide(color: Color(0xFF1E293B), width: 1)),
          ),
          child: Row(
            children: [
              // Tombol Tambah ke Keranjang
              Expanded(
                flex: 2,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF38BDF8),
                    disabledForegroundColor: const Color(0xFF475569),
                    side: BorderSide(
                      color: isAvailable
                          ? const Color(0xFF38BDF8)
                          : const Color(0xFF1E293B),
                      width: 1.4,
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: isAvailable
                      ? () => _handleAddToCart(context)
                      : null,
                  icon: const Icon(Icons.add_shopping_cart_rounded, size: 20),
                  label: const Text(
                    '+ Keranjang',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(width: 10),

              // Tombol Order Langsung via WhatsApp
              Expanded(
                flex: 3,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF16A34A),
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: const Color(0xFF1E293B),
                    disabledForegroundColor: const Color(0xFF64748B),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: isAvailable
                      ? () => _showOrderSheet(context)
                      : null,
                  icon: const Icon(Icons.chat_rounded, size: 20),
                  label: Text(
                    isAvailable ? 'Order via WA' : 'Stok Habis',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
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
