import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Praktikum PAB 2026',
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const WelcomeScreen(), 
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
             
              const Text(
                'Welcome to',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'PRAKTIKUM PAB 2026',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 30),

              // NBI / NIM Pengguna
              const Text(
                '1462300076',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 20),

      
              Image.asset(
                'assets/foto.jpeg',
                height: 200,
                width: 200,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 200,
                    width: 200,
                    color: Colors.grey[200],
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Center(
                        child: Text(
                          'Gambar gagal dimuat!\n1. Cek folder coba_project/assets/\n2. Cek baris assets di pubspec.yaml',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),

              // Nama Lengkap Pengguna
              const Text(
                'Dwiky Taufik Asmoro',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const Spacer(),

             
              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: () {
                    
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const PetAdoptScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF82CDA4), // Warna hijau pastel
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Masuk',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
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


class PetAdoptScreen extends StatefulWidget {
  const PetAdoptScreen({super.key});

  @override
  State<PetAdoptScreen> createState() => _PetAdoptScreenState();
}

class _PetAdoptScreenState extends State<PetAdoptScreen> {
  String selectedCategory = 'Kucing';

  
  final Map<String, Map<String, dynamic>> petData = {
    'Kucing': {
      'name': 'Luna',
      'breed': 'British Shorthair',
      'age': '3 Bulan',
      'status': 'DIVAKSIN',
      'desc': 'Luna adalah anak kucing yang sangat tenang dan suka bermanja-manja. Dia sudah terbiasa dengan lingkungan dalam ruangan dan sangat ramah.',
      'image': 'assets/luna.jpg',
    },
    'Anjing': {
      'name': 'Rocky',
      'breed': 'Golden Retriever',
      'age': '5 Bulan',
      'status': 'DIVAKSIN',
      'desc': 'Rocky sangat aktif, lincah, senang bermain lempar bola, dan sudah mendapatkan seluruh paket vaksinasi dasar hewan.',
      'image': 'assets/rocky.jpg',
    },
    'Kelinci': {
      'name': 'Mochi',
      'breed': 'Angora',
      'age': '2 Bulan',
      'status': 'BELUM VAKSIN',
      'desc': 'Mochi memiliki bulu yang sangat lebat, lembut, dan halus. Dia sangat gemar mengonsumsi sayuran segar dan wortel.',
      'image': 'assets/mochi.jpg',
    },
    'Burung': {
      'name': 'Boni',
      'breed': 'Lovebird',
      'age': '6 Bulan',
      'status': 'SEHAT',
      'desc': 'Boni memiliki perpaduan warna bulu yang sangat cerah dan eksotis. Kicauannya aktif dan merdu di pagi hari.',
      'image': 'assets/boni.jpg',
    },
  };

  
  void _showScheduleDialog(String petName) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
          contentPadding: const EdgeInsets.all(16),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.calendar_month, size: 28, color: Colors.redAccent),
              const SizedBox(height: 8),
              const Text(
                'Jadwalkan Kunjungan?',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black),
              ),
              const SizedBox(height: 4),
              Text(
                'Ingin menjadwalkan pertemuan dengan $petName di shelter akhir pekan ini?',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 11, color: Colors.black54),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 30,
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.black26),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
                          padding: EdgeInsets.zero,
                        ),
                        child: const Text('Batal', style: TextStyle(color: Colors.grey, fontSize: 11)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SizedBox(
                      height: 30,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Kunjungan untuk $petName dijadwalkan!')),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.redAccent,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
                          padding: EdgeInsets.zero,
                        ),
                        child: const Text('Ok', style: TextStyle(color: Colors.white, fontSize: 11)),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    var currentPet = petData[selectedCategory]!;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            // Header Atas Aplikasi
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Colors.black38, width: 1),
                ),
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.black87),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'BACK - PetAdopt',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
                  ),
                ],
              ),
            ),
            Container(height: 2, color: Colors.black12),

            // Konten Pemisah Tampilan Kiri dan Kanan
            Expanded(
              child: Row(
                children: [
                  
                  Expanded(
                    flex: 11,
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Expanded(
                            flex: 4,
                            child: Padding(
                              padding: EdgeInsets.only(top: 30.0),
                              child: Text(
                                'Project 1',
                                style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.black),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 6,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Banner Pet
                                Container(
                                  height: 100,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(6),
                                    color: Colors.grey[300],
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(6),
                                    child: Image.asset(
                                      'assets/pet_banner.jpg',
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) {
                                        return const Center(
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Icon(Icons.broken_image, color: Colors.grey),
                                              Text('Gagal memuat pet_banner.jpg', style: TextStyle(fontSize: 10, color: Colors.grey)),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                // Grid Tombol Kategori
                                Row(
                                  children: [
                                    Expanded(child: _buildCategoryButton('Kucing', Icons.pets, Colors.redAccent)),
                                    const SizedBox(width: 16),
                                    Expanded(child: _buildCategoryButton('Anjing', Icons.pets, Colors.redAccent)),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    Expanded(child: _buildCategoryButton('Kelinci', Icons.pets, Colors.redAccent)),
                                    const SizedBox(width: 16),
                                    Expanded(child: _buildCategoryButton('Burung', Icons.pets, Colors.redAccent)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Garis Pembatas Vertikal Tengah
                  const VerticalDivider(color: Colors.black12, width: 1),

                  
                  Expanded(
                    flex: 9,
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              )
                            ]
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Frame Foto Hewan Terpilih
                            Expanded(
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4),
                                  color: Colors.grey[200],
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(4),
                                  child: Image.asset(
                                    currentPet['image'],
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return const Center(
                                        child: Icon(Icons.broken_image, size: 36, color: Colors.grey),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            // Nama dan Label Status Vaksin
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  currentPet['name'],
                                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFE8F5E9),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    currentPet['status'],
                                    style: const TextStyle(
                                      color: Colors.green,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 9,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              '${currentPet['breed']} • ${currentPet['age']}',
                              style: const TextStyle(color: Colors.grey, fontSize: 11),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'Tentang ${currentPet['name']}',
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              currentPet['desc'],
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: Colors.black87, fontSize: 11, height: 1.3),
                            ),
                            const SizedBox(height: 14),
                            // Tombol Aksi Ajukan Adopsi
                            SizedBox(
                              width: double.infinity,
                              height: 36,
                              child: ElevatedButton(
                                onPressed: () {
                                  _showScheduleDialog(currentPet['name']);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF0D2C54),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                                child: const Text(
                                  'AJUKAN ADOPSI',
                                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            
            Container(height: 2, color: Colors.black12),
            Container(
              width: double.infinity,
              height: 14,
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: Colors.black38, width: 1),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  
  Widget _buildCategoryButton(String categoryName, IconData iconData, Color iconColor) {
    bool isSelected = selectedCategory == categoryName;
    return InkWell(
      onTap: () {
        setState(() {
          selectedCategory = categoryName;
        });
      },
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: isSelected ? const Color(0xFF82CDA4) : Colors.black12,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(iconData, color: iconColor, size: 16),
            const SizedBox(height: 2),
            Text(
              categoryName,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: Colors.black.withOpacity(0.75),
              ),
            ),
          ],
        ),
      ),
    );
  }
}