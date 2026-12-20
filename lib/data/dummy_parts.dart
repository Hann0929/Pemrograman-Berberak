import '../models/part_model.dart';

final List<String> categoriesData = [
  'Semua',
  'CVT & Pulley',
  'Shockbreaker',
  'Velg & Ban',
  'Pengereman',
  'Knalpot',
  'Aksesoris',
];

final List<PartModel> dummyModParts = [
  PartModel(
    name: 'Shockbreaker KTC Kytaco Extreme 300mm',
    partNumber: 'KTC-EXT-BEAT',
    price: 'Rp 1.250.000',
    stock: 5,
    category: 'Shockbreaker',
    imagePath: 'assets/images/shock_ktc.jpg',
  ),
  PartModel(
    name: 'Shockbreaker VND AK 111 B1 Tabung Bawah (Second Mulus)',
    partNumber: 'VND-AK111-2ND',
    price: 'Rp 480.000',
    stock: 2,
    category: 'Shockbreaker',
    imagePath: 'assets/images/shock_vnd.jpg',
  ),
  PartModel(
    name: 'Pulley Bubut Custom 13.8° + Interlock Beat',
    partNumber: 'CVT-K44-MOD',
    price: 'Rp 245.000',
    stock: 8,
    category: 'CVT & Pulley',
    imagePath: 'assets/images/pulley_bubut.jpg',
  ),
  PartModel(
    name: 'Mangkok Ganda Kartel Anti Gredeg Beat FI / ESP',
    partNumber: 'CVT-KZL-KTL',
    price: 'Rp 165.000',
    stock: 6,
    category: 'CVT & Pulley',
    imagePath: 'assets/images/mangkok_ganda.jpg',
  ),
  PartModel(
    name: 'Velg RCB SP522 Palang 5 Gold Ring 14 Beat',
    partNumber: 'RCB-SP522-GLD',
    price: 'Rp 1.650.000',
    stock: 3,
    category: 'Velg & Ban',
    imagePath: 'assets/images/velg_rcb.jpg',
  ),
  PartModel(
    name: 'Ban Pirelli Diablo Rosso Sport 90/80-14',
    partNumber: 'PIR-DRS-9080',
    price: 'Rp 415.000',
    stock: 4,
    category: 'Velg & Ban',
    imagePath: 'assets/images/ban_pirelli.jpg',
  ),
  PartModel(
    name: 'Master Rem Brembo Corsa Corta Copy Set',
    partNumber: 'RCS15-SET',
    price: 'Rp 380.000',
    stock: 0,
    category: 'Pengereman',
    imagePath: 'assets/images/master_rem.jpg',
  ),
  PartModel(
    name: 'Piringan Cakram TDR Floating 220mm + Breket',
    partNumber: 'TDR-DSC-220',
    price: 'Rp 320.000',
    stock: 4,
    category: 'Pengereman',
    imagePath: 'assets/images/piringan_cakram.jpg',
  ),
  PartModel(
    name: 'Knalpot R9 Misano Beat FI / ESP',
    partNumber: 'R9-MIS-BEAT',
    price: 'Rp 1.100.000',
    stock: 3,
    category: 'Knalpot',
    imagePath: 'assets/images/knalpot_r9.jpg',
  ),
  PartModel(
    name: 'Knalpot CMS Gen 1 Leher Stainless (Second)',
    partNumber: 'CMS-GEN1-2ND',
    price: 'Rp 650.000',
    stock: 1,
    category: 'Knalpot',
    imagePath: '', // Belum ada foto (bisa diisi nanti, misal knalpot_cms.jpg)
  ),
  PartModel(
    name: 'Visor Tameng Depan Carbon Kevlar Beat Deluxe',
    partNumber: 'ACC-VSR-CRB',
    price: 'Rp 135.000',
    stock: 7,
    category: 'Aksesoris',
    imagePath: '', // Belum ada foto (bisa diisi nanti, misal visor_carbon.jpg)
  ),
];
