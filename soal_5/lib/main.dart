import 'package:flutter/material.dart';

/*
================================================================================
SOAL 5: EVALUASI UX DESAIN
================================================================================

ANALISIS USER EXPERIENCE (UX) DASHBOARD MULTI-WIDGET:

1. NILAI USER EXPERIENCE (UX) TERBAIK:
   ✅ Hierarki Visual yang Jelas (9/10)
   - Penggunaan heading yang konsisten dengan font size 22 dan bold
   - Grouping konten yang logis: Kategori → Informasi → Aktivitas
   - Divider sebagai pemisah visual antar seksi
   - Color coding yang konsisten (hijau=positif, merah=negatif)
   
   ✅ Navigasi dan Scannability (8.5/10)
   - Layout vertikal dengan SingleChildScrollView memudahkan scrolling
   - Grid kategori memungkinkan akses cepat
   - Card elevation membuat setiap elemen mudah dibedakan
   - Icon yang intuitif dan relevan dengan konten
   
   ✅ Feedback Visual (8/10)
   - Card dengan elevation memberikan kesan interaktif
   - Color scheme yang berbeda untuk setiap kategori/aktivitas
   - Spacing yang konsisten (16px padding, 12px gap)

2. BAGIAN YANG MASIH BISA DITINGKATKAN:

   ⚠️ SPACING & WHITESPACE:
   - Spacing antar elemen sudah cukup baik (16px, 12px, 8px)
   - Bisa ditingkatkan: Tambah padding top/bottom di setiap seksi untuk breathing room
   - Grid spacing 16px sudah ideal untuk 2 kolom
   
   ⚠️ WARNA & KONTRAS:
   - Penggunaan color.withOpacity(0.1) untuk background sudah baik
   - Bisa ditingkatkan: Kontras text pada subtitle bisa lebih gelap (grey[600] → grey[700])
   - Color palette sudah konsisten namun bisa tambahkan dark mode support
   
   ⚠️ READABILITY & ACCESSIBILITY:
   - Font size sudah proporsional (22 heading, 18 value, 16 title, 14-15 body)
   - Bisa ditingkatkan: Tambah line height untuk text yang panjang
   - Icon size 48px di grid dan 32px di card sudah ideal
   - Perlu semantic labels untuk screen readers (accessibility)

3. PRINSIP MATERIAL DESIGN YANG DITERAPKAN:

   ✅ Elevation & Depth:
   - Card elevation: 2-3 untuk hierarchy
   - AppBar elevation: 2 untuk konsistensi
   - Border radius: 12-16px untuk modern look
   
   ✅ Motion & Animation:
   - Saat ini: Static design
   - Bisa ditambahkan: Ripple effect pada tap, subtle animation saat scroll
   
   ✅ Color System:
   - Primary: Blue (AppBar, kategori transportasi)
   - Accent colors: Orange, Red, Purple, Green (kategori & status)
   - Neutral: Grey untuk subtitle/secondary text
   - Semantic colors: Green (+), Red (-) untuk transaksi
   
   ✅ Typography Scale:
   - Display: 22px bold (Section headers)
   - Title: 18px bold (Values)
   - Body: 15-16px (Content)
   - Caption: 13-14px (Subtitle, metadata)
   
   ✅ Layout & Spacing:
   - 8px base unit untuk consistency
   - Padding: 16px (sections), 12px (cards), 8px (list items)
   - Grid: 2 columns dengan aspect ratio 1.3
   
   ✅ Component Design:
   - Card: Rounded corners, elevation, padding
   - ListTile: Leading icon, title, subtitle, trailing
   - Container: Background color, border, padding
   
   ⚠️ YANG BELUM OPTIMAL:
   - Interactive states: Belum ada hover/pressed state
   - Loading states: Belum ada skeleton/shimmer
   - Empty states: Belum ada handling untuk data kosong
   - Error handling: Belum ada error message UI

KESIMPULAN:
Dashboard ini memiliki UX yang BAIK (8/10) dengan hierarki visual yang jelas,
spacing yang konsisten, dan color coding yang intuitif. Area improvement utama
ada di interactivity, accessibility, dan responsive states.
*/

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dashboard Multi-widget',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const DashboardScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Bagian atas: GridView kategori
            Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Kategori',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 16),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.3,
                    children: [
                      _buildCategoryCard(
                        icon: Icons.shopping_bag,
                        title: 'Belanja',
                        color: Colors.orange,
                      ),
                      _buildCategoryCard(
                        icon: Icons.restaurant,
                        title: 'Makanan',
                        color: Colors.red,
                      ),
                      _buildCategoryCard(
                        icon: Icons.directions_car,
                        title: 'Transportasi',
                        color: Colors.blue,
                      ),
                      _buildCategoryCard(
                        icon: Icons.movie,
                        title: 'Hiburan',
                        color: Colors.purple,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const Divider(thickness: 1, height: 1),

            // Bagian tengah: Card informasi singkat
            Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Informasi Singkat',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildInfoCard(
                    icon: Icons.account_balance_wallet,
                    title: 'Saldo Tersedia',
                    value: 'Rp 2.500.000',
                    color: Colors.green,
                  ),
                  const SizedBox(height: 12),
                  _buildInfoCard(
                    icon: Icons.trending_up,
                    title: 'Pengeluaran Bulan Ini',
                    value: 'Rp 1.250.000',
                    color: Colors.orange,
                  ),
                  const SizedBox(height: 12),
                  _buildInfoCard(
                    icon: Icons.savings,
                    title: 'Target Tabungan',
                    value: 'Rp 5.000.000',
                    color: Colors.blue,
                  ),
                ],
              ),
            ),

            const Divider(thickness: 1, height: 1),

            // Bagian bawah: ListTile aktivitas terakhir
            Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Aktivitas Terakhir',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildActivityTile(
                    icon: Icons.shopping_cart,
                    title: 'Belanja di Supermarket',
                    subtitle: 'Hari ini, 14:30',
                    amount: '- Rp 150.000',
                    color: Colors.red,
                  ),
                  _buildActivityTile(
                    icon: Icons.local_cafe,
                    title: 'Kopi di Café',
                    subtitle: 'Hari ini, 10:15',
                    amount: '- Rp 45.000',
                    color: Colors.brown,
                  ),
                  _buildActivityTile(
                    icon: Icons.attach_money,
                    title: 'Gaji Bulanan',
                    subtitle: 'Kemarin, 09:00',
                    amount: '+ Rp 5.000.000',
                    color: Colors.green,
                  ),
                  _buildActivityTile(
                    icon: Icons.electric_bolt,
                    title: 'Bayar Listrik',
                    subtitle: '2 hari lalu',
                    amount: '- Rp 250.000',
                    color: Colors.orange,
                  ),
                  _buildActivityTile(
                    icon: Icons.phone_android,
                    title: 'Pulsa & Paket Data',
                    subtitle: '3 hari lalu',
                    amount: '- Rp 100.000',
                    color: Colors.blue,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard({
    required IconData icon,
    required String title,
    required Color color,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3), width: 2),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 48, color: color),
          const SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 32, color: color),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required String amount,
    required Color color,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(color: Colors.grey[600], fontSize: 13),
        ),
        trailing: Text(
          amount,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
            color: amount.startsWith('+') ? Colors.green : Colors.red,
          ),
        ),
      ),
    );
  }
}
