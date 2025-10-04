import 'package:flutter/material.dart';
import 'profile_screen.dart';
import 'objek_wisata_screen.dart';
import 'jadwal_screen.dart';
import 'models/destinasi_model.dart'; // Impor model
import 'detail_wisata_screen.dart';   // Impor halaman detail
import 'riwayat_screen.dart'; // <-- TAMBAHKAN BARIS INI



// BAGIAN 1: "Otak" Halaman (Mengatur Navigasi)
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // Daftar halaman yang akan ditampilkan di setiap tab
  static final List<Widget> _widgetOptions = <Widget>[
    const HomeContent(),
    const ObjekWisataScreen(),
    const JadwalScreen(),
    const ProfileScreen(),
  ];

  // Fungsi untuk mengubah halaman saat tab ditekan
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.attractions), label: 'Objek Wisata'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month_outlined), label: 'Jadwal'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}

// BAGIAN 2: Tampilan Visual Halaman Home
class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    // Data Destinasi Unggulan (menggunakan Class Destinasi)
    final List<Destinasi> featuredDestinasi = [
      Destinasi(
        nama: 'Menara Teratai',
        deskripsi: 'Landmark terbaru Purwokerto dengan panorama 360° kota.',
        deskripsiLengkap:
            'Menara Teratai adalah ikon terbaru kebanggaan warga Banyumas yang menjulang di pusat kota Purwokerto. Dengan ketinggian 117 meter, menara ini menawarkan pemandangan 360 derajat yang memukau, meliputi seluruh penjuru kota hingga gagahnya Gunung Slamet.',
        lokasi: 'Purwokerto',
        imageUrl: 'assets/images/menara_teratai.jpg',
      ),
      Destinasi(
        nama: 'Taman Mas Kemambang',
        deskripsi: 'Taman apung di pusat kota yang asri dan penuh kuliner.',
        deskripsiLengkap:
            'Taman Mas Kemambang adalah sebuah oase di tengah hiruk pikuk kota Purwokerto. Konsep taman apungnya yang unik, dikelilingi oleh danau buatan, menciptakan suasana yang sejuk dan menenangkan.',
        lokasi: 'Purwokerto',
        imageUrl: 'assets/images/mas_kemambang.png',
      ),
      Destinasi(
        nama: 'Madhang Maning Park',
        deskripsi: 'Pusat kuliner UMKM dengan nuansa terbuka dan ramah keluarga.',
        deskripsiLengkap:
            'Madhang Maning Park adalah surga bagi para pecinta kuliner. Berlokasi strategis, taman kuliner ini menampung puluhan UMKM yang menyajikan beragam hidangan khas Banyumas hingga makanan kekinian.',
        lokasi: 'Purwokerto',
        imageUrl: 'assets/images/madhang_maning.jpg',
      ),
    ];

    // Data Jadwal Event
    final List<Map<String, String>> upcomingEvents = [
      {'acara': 'Festival Lampion', 'lokasi': 'Taman Mas Kemambang', 'tanggal': 'Sabtu, 4 Oktober 2025'},
      {'acara': 'Pameran UMKM Banyumas', 'lokasi': 'Madhang Maning Park', 'tanggal': 'Jumat, 10 Oktober 2025'},
      {'acara': 'Live Music Akustik', 'lokasi': 'Menara Teratai Skydeck', 'tanggal': 'Setiap Sabtu Malam'},
    ];

    return Stack(
      children: [
        Container(color: Colors.blue, height: MediaQuery.of(context).size.height * 0.4),
        SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildAppBar(context),
                const SizedBox(height: 24),
                _buildSearchBar(),
                const SizedBox(height: 24),
                _buildSectionTitle('Destinasi Unggulan'),
                _buildFeaturedDestinations(context, featuredDestinasi),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(16.0),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildUpcomingEventsTitle(context),
                      const SizedBox(height: 16),
                      _buildEventsList(upcomingEvents),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }

// Di dalam class HomeContent

// Di dalam class HomeContent (file home_screen.dart)

Widget _buildAppBar(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Selamat Datang di', style: TextStyle(color: Colors.white70)),
            Text(
              'BLUD Pariwisata',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),

        PopupMenuButton<String>(
          icon: const Icon(Icons.menu, color: Colors.white),
          onSelected: (String result) {
            // --- PERUBAHAN LOGIKA ADA DI SINI ---

            if (result == 'riwayat') {
              // --- PERUBAHAN DI SINI ---
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const RiwayatScreen()),
              );
            }
          },
          itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
            const PopupMenuItem<String>(
              value: 'riwayat',
              child: ListTile(
                leading: Icon(Icons.history),
                title: Text('Riwayat Pengajuan'),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Cari destinasi wisata...',
          prefixIcon: const Icon(Icons.search, color: Colors.grey),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.0),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
      ),
    );
  }

  Widget _buildFeaturedDestinations(BuildContext context, List<Destinasi> destinasiList) {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 16, right: 8),
        itemCount: destinasiList.length,
        itemBuilder: (context, index) {
          final destinasi = destinasiList[index];
          return Card(
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            margin: const EdgeInsets.only(right: 8),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailWisataScreen(destinasi: destinasi),
                  ),
                );
              },
              child: Container(
                width: 150,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(destinasi.imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.black.withOpacity(0.6), Colors.transparent],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      destinasi.nama,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
  
  Widget _buildUpcomingEventsTitle(BuildContext context) {
      return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('Jadwal Event Terkini', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black)),
        TextButton(
          onPressed: () {
            // Cari _HomeScreenState dan panggil method _onItemTapped untuk pindah tab
            final homeScreenState = context.findAncestorStateOfType<_HomeScreenState>();
            homeScreenState?._onItemTapped(2); // Indeks 2 adalah Jadwal
          },
          child: const Text('Lihat semua'),
        ),
      ],
    );
  }

  Widget _buildEventsList(List<Map<String, String>> eventList) {
    return Column(
      children: eventList.map((event) {
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          color: Colors.grey[100],
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ListTile(
            leading: const Icon(Icons.calendar_today, color: Colors.blue),
            title: Text(event['acara']!, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('${event['lokasi']}\n${event['tanggal']}'),
            isThreeLine: true,
          ),
        );
      }).toList(),
    );
  }
}