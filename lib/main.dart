import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const SkillBantuinApp());
}

class SkillBantuinApp extends StatelessWidget {
  const SkillBantuinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SkillBantuin',
      theme: ThemeData(
        primaryColor: const Color(0xFF2563EB),
        colorScheme: ColorScheme.light(
          primary: const Color(0xFF2563EB),
          secondary: const Color(0xFF3B82F6),
          surface: Colors.white,
          background: Colors.grey[50]!,
        ),
        scaffoldBackgroundColor: Colors.grey[50],
        fontFamily: 'Inter',
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF1F2937),
          elevation: 0,
          centerTitle: false,
          systemOverlayStyle: SystemUiOverlayStyle.dark,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey[200]!),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF2563EB), width: 2),
          ),
        ),
        useMaterial3: true,
      ),
      home: const RoleSelectionPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// ==================== ROLE SELECTION PAGE ====================
class RoleSelectionPage extends StatelessWidget {
  const RoleSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [const Color(0xFF2563EB), const Color(0xFF1E40AF)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Icon(Icons.work_outline, size: 60, color: Color(0xFF2563EB)),
                ),
                const SizedBox(height: 32),
                const Text(
                  'SkillBantuin',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Platform Freelance Terpercaya',
                  style: TextStyle(fontSize: 16, color: Colors.white70),
                ),
                const SizedBox(height: 48),
                const Text(
                  'Masuk sebagai:',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MainNavigationScreen(userRole: UserRole.client),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF2563EB),
                    minimumSize: const Size(double.infinity, 55),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text('Klien - Cari Freelancer', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 16),
                OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MainNavigationScreen(userRole: UserRole.freelancer),
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white),
                    minimumSize: const Size(double.infinity, 55),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text('Freelancer - Cari Proyek', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 24),
                TextButton(
                  onPressed: () {},
                  child: const Text('Belum punya akun? Daftar', style: TextStyle(color: Colors.white70)),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

enum UserRole { client, freelancer }

// ==================== MAIN NAVIGATION ====================
class MainNavigationScreen extends StatefulWidget {
  final UserRole userRole;
  const MainNavigationScreen({super.key, required this.userRole});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  late List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    if (widget.userRole == UserRole.client) {
      _pages = const [
        ClientHomePage(),
        ClientSearchPage(),
        ClientProjectsPage(),
        ClientChatPage(),
        ClientProfilePage(),
      ];
    } else {
      _pages = const [
        FreelancerHomePage(),
        FreelancerSearchPage(),
        FreelancerProjectsPage(),
        FreelancerChatPage(),
        FreelancerProfilePage(),
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<BottomNavigationBarItem> items = widget.userRole == UserRole.client
        ? const [
            BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Beranda'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Cari'),
            BottomNavigationBarItem(icon: Icon(Icons.folder_outlined), label: 'Proyek'),
            BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),
            BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profil'),
          ]
        : const [
            BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Beranda'),
            BottomNavigationBarItem(icon: Icon(Icons.work_outline), label: 'Cari Proyek'),
            BottomNavigationBarItem(icon: Icon(Icons.history_outlined), label: 'Lamaran'),
            BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),
            BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profil'),
          ];

    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xFF2563EB),
          unselectedItemColor: Colors.grey[400],
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 11),
          unselectedLabelStyle: const TextStyle(fontSize: 11),
          items: items,
        ),
      ),
    );
  }
}

// ==================== CLIENT: HOME PAGE ====================
class ClientHomePage extends StatelessWidget {
  const ClientHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('SkillBantuin', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF2563EB))),
        actions: [
          IconButton(icon: const Icon(Icons.notifications_none), onPressed: () {}),
          const CircleAvatar(radius: 16, backgroundColor: Color(0xFF2563EB), child: Icon(Icons.person, size: 18, color: Colors.white)),
          const SizedBox(width: 16),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [Color(0xFF2563EB), Color(0xFF1E40AF)]),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Butuh Freelancer?', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 8),
                              Text('Posting proyek Anda dan dapatkan penawaran dari freelancer terverifikasi', style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 13)),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: const Color(0xFF2563EB)),
                                child: const Text('+ Posting Proyek'),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.work_outline, color: Colors.white, size: 60),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text('Kategori Populer', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 100,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _buildCategoryCard('UI/UX Design', Icons.design_services, 250),
                        _buildCategoryCard('Web Dev', Icons.code, 180),
                        _buildCategoryCard('Mobile Dev', Icons.phone_android, 200),
                        _buildCategoryCard('Writing', Icons.edit, 120),
                        _buildCategoryCard('Marketing', Icons.trending_up, 95),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Freelancer Terbaik', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text('Lihat Semua', style: TextStyle(color: Color(0xFF2563EB), fontSize: 13)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildFreelancerCard('Ahmad Rizki', 'UI/UX Designer', 4.9, 120, 85, 'https://via.placeholder.com/50'),
                _buildFreelancerCard('Siti Nurhaliza', 'Flutter Developer', 4.8, 95, 120, 'https://via.placeholder.com/50'),
                _buildFreelancerCard('Budi Santoso', 'Backend Engineer', 5.0, 200, 150, 'https://via.placeholder.com/50'),
              ]),
            ),
          ),
          const SliverPadding(padding: EdgeInsets.only(bottom: 24)),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(String title, IconData icon, int price) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 32, color: const Color(0xFF2563EB)),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text('Start from \$$price', style: TextStyle(fontSize: 10, color: Colors.grey[600])),
        ],
      ),
    );
  }

  Widget _buildFreelancerCard(String name, String skill, double rating, int projects, int price, String imageUrl) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Container(width: 50, height: 50, decoration: BoxDecoration(color: const Color(0xFF2563EB).withOpacity(0.1), borderRadius: BorderRadius.circular(25)), child: const Icon(Icons.person, color: Color(0xFF2563EB))),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(skill, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                Row(children: [const Icon(Icons.star, size: 14, color: Color(0xFFF59E0B)), Text(' $rating ($projects proyek)')]),
              ],
            ),
          ),
          Column(
            children: [
              Text('\$$price', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2563EB))),
              const SizedBox(height: 4),
              ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(minimumSize: const Size(70, 30)), child: const Text('Hire', style: TextStyle(fontSize: 12))),
            ],
          ),
        ],
      ),
    );
  }
}

// ==================== CLIENT: SEARCH PAGE ====================
class ClientSearchPage extends StatelessWidget {
  const ClientSearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cari Freelancer')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Cari freelancer berdasarkan skill...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(icon: const Icon(Icons.tune), onPressed: () {}),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildSearchResult('Muhammad Abdullah', 'Full Stack Developer', 4.9, 45, 150),
                _buildSearchResult('Dewi Sartika', 'UI/UX Designer', 5.0, 32, 120),
                _buildSearchResult('Rizky Febian', 'Mobile Developer', 4.7, 28, 180),
                _buildSearchResult('Andi Wijaya', 'Data Scientist', 4.8, 15, 250),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResult(String name, String skill, double rating, int projects, int price) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Container(width: 50, height: 50, decoration: BoxDecoration(color: const Color(0xFF2563EB).withOpacity(0.1), borderRadius: BorderRadius.circular(25)), child: const Icon(Icons.person, color: Color(0xFF2563EB))),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(skill, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                Row(children: [const Icon(Icons.star, size: 12, color: Color(0xFFF59E0B)), Text(' $rating ($projects proyek)')]),
              ],
            ),
          ),
          Column(
            children: [
              Text('\$$price/h', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2563EB))),
              const SizedBox(height: 4),
              OutlinedButton(onPressed: () {}, child: const Text('Lihat', style: TextStyle(fontSize: 12))),
            ],
          ),
        ],
      ),
    );
  }
}

// ==================== CLIENT: PROJECTS PAGE ====================
class ClientProjectsPage extends StatelessWidget {
  const ClientProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Proyek Saya'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            onPressed: () {},
            tooltip: 'Posting Proyek Baru',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildProjectCard('Aplikasi Mobile E-Commerce', 'Sedang Berjalan', 0.6, 500, 'Ahmad Rizki'),
          _buildProjectCard('Redesign Website Perusahaan', 'Menunggu Konfirmasi', 0.3, 350, 'Menunggu'),
          _buildProjectCard('Landing Page Startup', 'Selesai', 1.0, 200, 'Siti Nurhaliza'),
          _buildProjectCard('Sistem Manajemen Database', 'Dalam Review', 0.8, 750, 'Budi Santoso'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF2563EB),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildProjectCard(String title, String status, double progress, int budget, String assignedTo) {
    Color statusColor;
    switch (status) {
      case 'Sedang Berjalan':
        statusColor = const Color(0xFF2563EB);
        break;
      case 'Selesai':
        statusColor = const Color(0xFF10B981);
        break;
      case 'Dalam Review':
        statusColor = const Color(0xFFF59E0B);
        break;
      default:
        statusColor = Colors.grey;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
              Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: Text(status, style: TextStyle(fontSize: 11, color: statusColor, fontWeight: FontWeight.w600))),
            ],
          ),
          const SizedBox(height: 12),
          if (progress > 0) ...[
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Progress', style: TextStyle(fontSize: 12, color: Colors.grey[600])), Text('${(progress * 100).toInt()}%', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600))]),
            const SizedBox(height: 4),
            ClipRRect(borderRadius: BorderRadius.circular(10), child: LinearProgressIndicator(value: progress, backgroundColor: Colors.grey[200], color: const Color(0xFF2563EB), minHeight: 6)),
          ],
          const SizedBox(height: 12),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Budget: \$$budget', style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF2563EB))), Text('Freelancer: $assignedTo', style: TextStyle(fontSize: 12, color: Colors.grey[600]))]),
        ],
      ),
    );
  }
}

// ==================== CLIENT: CHAT PAGE ====================
class ClientChatPage extends StatelessWidget {
  const ClientChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pesan')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildChatItem('Ahmad Rizki', 'UI/UX Designer', 'Progres project sudah 60%', '10:30', true),
          _buildChatItem('Siti Nurhaliza', 'Flutter Developer', 'Apakah ada revisi lagi?', '09:15', false),
          _buildChatItem('Budi Santoso', 'Backend Engineer', 'API sudah selesai', 'Kemarin', false),
        ],
      ),
    );
  }

  Widget _buildChatItem(String name, String role, String lastMessage, String time, bool isActive) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Stack(
            children: [
              Container(width: 50, height: 50, decoration: BoxDecoration(color: const Color(0xFF2563EB).withOpacity(0.1), borderRadius: BorderRadius.circular(25)), child: const Icon(Icons.person, color: Color(0xFF2563EB))),
              if (isActive) Positioned(bottom: 0, right: 0, child: Container(width: 12, height: 12, decoration: const BoxDecoration(color: Color(0xFF10B981), shape: BoxShape.circle))),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(role, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                Text(lastMessage, style: TextStyle(fontSize: 12, color: Colors.grey[500]), maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          Text(time, style: TextStyle(fontSize: 11, color: Colors.grey[500])),
        ],
      ),
    );
  }
}

// ==================== CLIENT: PROFILE PAGE ====================
class ClientProfilePage extends StatelessWidget {
  const ClientProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil Saya'), actions: [IconButton(icon: const Icon(Icons.edit), onPressed: () {})]),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: Column(
              children: [
                Container(width: 100, height: 100, decoration: BoxDecoration(color: const Color(0xFF2563EB).withOpacity(0.1), shape: BoxShape.circle), child: const Icon(Icons.business, size: 50, color: Color(0xFF2563EB))),
                const SizedBox(height: 12),
                const Text('PT Maju Bersama', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                const Text('info@majubersama.com', style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildProfileSection('Informasi Perusahaan', [
            'Bidang: Teknologi Informasi',
            'Lokasi: Jakarta, Indonesia',
            'Bergabung: Januari 2024',
            'Total Proyek: 12 Proyek',
          ]),
          const SizedBox(height: 16),
          _buildProfileSection('Metode Pembayaran', [
            'Visa •••• 4242',
            'Bank BCA - 1234567890',
          ]),
          const SizedBox(height: 16),
          _buildProfileSection('Pengaturan', [
            'Verifikasi Email',
            'Verifikasi Nomor HP',
            'Notifikasi',
            'Keamanan',
          ]),
          const SizedBox(height: 16),
          OutlinedButton(onPressed: () {}, style: OutlinedButton.styleFrom(foregroundColor: Colors.red), child: const Text('Logout')),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildProfileSection(String title, List<String> items) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          ...items.map((item) => Padding(padding: const EdgeInsets.only(bottom: 8), child: Text(item, style: const TextStyle(fontSize: 14)))),
        ],
      ),
    );
  }
}

// ==================== FREELANCER: HOME PAGE ====================
class FreelancerHomePage extends StatelessWidget {
  const FreelancerHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('SkillBantuin', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF2563EB))),
        actions: [
          IconButton(icon: const Icon(Icons.notifications_none), onPressed: () {}),
          const CircleAvatar(radius: 16, backgroundColor: Color(0xFF2563EB), child: Icon(Icons.person, size: 18, color: Colors.white)),
          const SizedBox(width: 16),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [Color(0xFF2563EB), Color(0xFF1E40AF)]),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Halo, Freelancer!', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 8),
                              Text('Tingkatkan portfolio Anda dan dapatkan proyek terbaru', style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 13)),
                              const SizedBox(height: 16),
                              OutlinedButton(
                                onPressed: () {},
                                style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white)),
                                child: const Text('+ Tambah Portfolio'),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.folder_special, color: Colors.white, size: 60),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildStatsCard(),
                  const SizedBox(height: 24),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Rekomendasi Proyek', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text('Lihat Semua', style: TextStyle(color: Color(0xFF2563EB), fontSize: 13)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildProjectRecommendation('Aplikasi E-Commerce', 'Full Stack Developer', 500, '2 hari lalu', 4.8),
                _buildProjectRecommendation('Redesign Website', 'UI/UX Designer', 350, '1 hari lalu', 4.9),
                _buildProjectRecommendation('API Integration', 'Backend Engineer', 400, '3 hari lalu', 5.0),
              ]),
            ),
          ),
          const SliverPadding(padding: EdgeInsets.only(bottom: 24)),
        ],
      ),
    );
  }

  Widget _buildStatsCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem('Total Pendapatan', '\$2,450'),
          _buildStatItem('Proyek Selesai', '12'),
          _buildStatItem('Rating', '4.9'),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF2563EB))),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
      ],
    );
  }

  Widget _buildProjectRecommendation(String title, String category, int budget, String posted, double rating) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))), Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: const Color(0xFFF59E0B).withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: Text('Budget: \$$budget', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFFF59E0B))))]),
          const SizedBox(height: 8),
          Text(category, style: TextStyle(fontSize: 13, color: Colors.grey[600])),
          const SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Diposting: $posted', style: TextStyle(fontSize: 12, color: Colors.grey[500])), ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(minimumSize: const Size(80, 32)), child: const Text('Lamar', style: TextStyle(fontSize: 12)))]),
        ],
      ),
    );
  }
}

// ==================== FREELANCER: SEARCH PROJECTS PAGE ====================
class FreelancerSearchPage extends StatelessWidget {
  const FreelancerSearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cari Proyek')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Cari proyek berdasarkan kategori...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(icon: const Icon(Icons.tune), onPressed: () {}),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildProjectItem('Mobile App Development', 'Flutter Developer', 800, 50, '5 hari yang lalu'),
                _buildProjectItem('Website Corporate', 'Web Developer', 600, 30, '3 hari yang lalu'),
                _buildProjectItem('UI/UX Design', 'Product Designer', 450, 40, '1 hari yang lalu'),
                _buildProjectItem('Database Migration', 'Database Engineer', 1000, 20, '2 hari yang lalu'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectItem(String title, String skill, int budget, int applicants, String posted) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 4),
          Text(skill, style: TextStyle(fontSize: 13, color: Colors.grey[600])),
          const SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Budget: \$$budget', style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF2563EB))), Text('$applicants melamar', style: TextStyle(fontSize: 12, color: Colors.grey[500]))]),
          const SizedBox(height: 4),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Diposting: $posted', style: TextStyle(fontSize: 12, color: Colors.grey[500])), ElevatedButton(onPressed: () {}, child: const Text('Lamar Sekarang', style: TextStyle(fontSize: 12)))]),
        ],
      ),
    );
  }
}

// ==================== FREELANCER: PROJECTS/APPLICATIONS PAGE ====================
class FreelancerProjectsPage extends StatelessWidget {
  const FreelancerProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lamaran Saya')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildApplicationCard('Aplikasi E-Commerce', 'Diterima', 'Sedang Berjalan', 500, 0.4),
          _buildApplicationCard('Redesign Website', 'Menunggu', 'Dalam Review', 350, 0.0),
          _buildApplicationCard('Database Migration', 'Selesai', 'Selesai', 1000, 1.0),
          _buildApplicationCard('API Integration', 'Ditolak', 'Tidak Dilanjutkan', 400, 0.0),
        ],
      ),
    );
  }

  Widget _buildApplicationCard(String title, String status, String progressStatus, int budget, double progress) {
    Color statusColor = status == 'Diterima' ? const Color(0xFF10B981) : (status == 'Menunggu' ? const Color(0xFFF59E0B) : Colors.red);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)), Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: Text(status, style: TextStyle(fontSize: 11, color: statusColor, fontWeight: FontWeight.w600)))]),
          const SizedBox(height: 8),
          Text('Budget: \$$budget', style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF2563EB))),
          if (progress > 0) ...[
            const SizedBox(height: 12),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Progress', style: TextStyle(fontSize: 12, color: Colors.grey[600])), Text('${(progress * 100).toInt()}%', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600))]),
            const SizedBox(height: 4),
            ClipRRect(borderRadius: BorderRadius.circular(10), child: LinearProgressIndicator(value: progress, backgroundColor: Colors.grey[200], color: const Color(0xFF2563EB), minHeight: 6)),
          ],
          const SizedBox(height: 12),
          Text('Status: $progressStatus', style: TextStyle(fontSize: 13, color: Colors.grey[600])),
        ],
      ),
    );
  }
}

// ==================== FREELANCER: CHAT PAGE ====================
class FreelancerChatPage extends StatelessWidget {
  const FreelancerChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pesan')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildChatItem('PT Maju Bersama', 'Klien', 'Progres project sudah 60%', '10:30', true),
          _buildChatItem('Startup Inovasi', 'Klien', 'Apakah ada revisi lagi?', '09:15', false),
          _buildChatItem('CV Kreatif', 'Klien', 'Terima kasih atas kerjanya', 'Kemarin', false),
        ],
      ),
    );
  }

  Widget _buildChatItem(String name, String role, String lastMessage, String time, bool isActive) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Stack(
            children: [
              Container(width: 50, height: 50, decoration: BoxDecoration(color: const Color(0xFF2563EB).withOpacity(0.1), borderRadius: BorderRadius.circular(25)), child: const Icon(Icons.business, color: Color(0xFF2563EB))),
              if (isActive) Positioned(bottom: 0, right: 0, child: Container(width: 12, height: 12, decoration: const BoxDecoration(color: Color(0xFF10B981), shape: BoxShape.circle))),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(role, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                Text(lastMessage, style: TextStyle(fontSize: 12, color: Colors.grey[500]), maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          Text(time, style: TextStyle(fontSize: 11, color: Colors.grey[500])),
        ],
      ),
    );
  }
}

// ==================== FREELANCER: PROFILE PAGE ====================
class FreelancerProfilePage extends StatelessWidget {
  const FreelancerProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil Freelancer'), actions: [IconButton(icon: const Icon(Icons.edit), onPressed: () {})]),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: Column(
              children: [
                Container(width: 100, height: 100, decoration: BoxDecoration(color: const Color(0xFF2563EB).withOpacity(0.1), shape: BoxShape.circle), child: const Icon(Icons.person, size: 50, color: Color(0xFF2563EB))),
                const SizedBox(height: 12),
                const Text('Ahmad Rizki', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                const Text('Full Stack Developer', style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 8),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [const Icon(Icons.star, color: Color(0xFFF59E0B), size: 16), const Text(' 4.9'), const SizedBox(width: 16), const Icon(Icons.work, size: 16), const Text(' 12 Proyek'), const SizedBox(width: 16), const Icon(Icons.attach_money), const Text(' \$2,450')]),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildProfileSection('Portfolio', [
            'E-Commerce App - Flutter',
            'Company Profile Website',
            'Mobile Banking UI/UX',
          ]),
          const SizedBox(height: 16),
          _buildProfileSection('Keahlian', [
            'Flutter & Dart',
            'Laravel & PHP',
            'UI/UX Design',
            'Database Management',
          ]),
          const SizedBox(height: 16),
          _buildProfileSection('Pengaturan Akun', [
            'Verifikasi Email',
            'Verifikasi KTP',
            'Pengaturan Notifikasi',
            'Metode Penarikan Dana',
          ]),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2563EB)),
            child: const Text('Tarik Dana Sekarang'),
          ),
          const SizedBox(height: 16),
          OutlinedButton(onPressed: () {}, style: OutlinedButton.styleFrom(foregroundColor: Colors.red), child: const Text('Logout')),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildProfileSection(String title, List<String> items) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          ...items.map((item) => Padding(padding: const EdgeInsets.only(bottom: 8), child: Row(children: [const Icon(Icons.check_circle, size: 16, color: Color(0xFF2563EB)), const SizedBox(width: 8), Text(item, style: const TextStyle(fontSize: 14))]))),
        ],
      ),
    );
  }
}