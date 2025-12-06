import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // ใช้สีม่วงเข้มเป็นสีหลัก (Purple)
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF673AB7)),
        useMaterial3: true,
      ),
      home: const ProfilePage(),
    );
  }
}

// ===============================================
// 1. Profile Page (หน้าแรก) พร้อม Navigation
// ===============================================
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Widget _buildDetailItem({
    required IconData icon,
    required Color iconBackgroundColor,
    required String title,
    required String detail,
  }) {
    return ListTile(
      leading: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: iconBackgroundColor.withOpacity(0.15),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          color: iconBackgroundColor,
          size: 24,
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: Text(
        detail,
        style: TextStyle(
          color: Colors.grey[700],
          fontSize: 14,
        ),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 0),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    const Color headerColor = Color(0xFF9370DB);
    return Container(
      padding: const EdgeInsets.only(top: 60, bottom: 24, left: 20, right: 20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [headerColor, Color(0xFFB0A2C9)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: <Widget>[
          const Text(
            'ข้อมูลส่วนตัว',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          const CircleAvatar(
            radius: 50,
            backgroundColor: Colors.white,
            child: CircleAvatar(
              radius: 47,
              backgroundImage: NetworkImage('https://e-sis.e-tech.ac.th/etech/Moduls/studentPhotos/photo/2567/6721611169803.jpg'),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Phailin Thintabsarn',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            'phailin.thintabsarn@e-tech.ac.th',
            style: TextStyle(
              color: Color(0xFFE0F7FA),
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F0F5),
      body: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          _buildProfileHeader(context),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'รายละเอียดการติดต่อและการศึกษา',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Divider(height: 24),

                    _buildDetailItem(
                      icon: Icons.phone,
                      iconBackgroundColor: const Color(0xFF00CED1),
                      title: 'เบอร์โทรศัพท์',
                      detail: '092-538-6614',
                    ),
                    _buildDetailItem(
                      icon: Icons.cake,
                      iconBackgroundColor: const Color(0xFFFF69B4),
                      title: 'วันเกิด',
                      detail: '14 เมษายน 2548',
                    ),
                    _buildDetailItem(
                      icon: Icons.location_on,
                      iconBackgroundColor: const Color(0xFFFFD700),
                      title: 'ที่อยู่',
                      detail: 'ชลบุรี',
                    ),
                    _buildDetailItem(
                      icon: Icons.school,
                      iconBackgroundColor: const Color(0xFF9932CC),
                      title: 'การศึกษา',
                      detail: 'วิทยาลัยเทคโนโลยีภาคตะวันออก (อี.เทค)',
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ปุ่มนำทางไปหน้า ProfilePage2 ที่ถูกแก้ไข
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
            child: ElevatedButton(
              onPressed: () {
                // *** Logic การนำทาง ***
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProfilePage2()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF9370DB),
                padding: const EdgeInsets.symmetric(vertical: 14.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                elevation: 4,
              ),
              child: const Text(
                'ไปยังหน้า 2',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
/// ===============================================
// 2. Profile Page 2 (หน้า Social Media - Dark Mode)
// ===============================================
class ProfilePage2 extends StatelessWidget {
  const ProfilePage2({super.key});
  // Widget ย่อยสำหรับแสดงตัวเลขสถิติ
  Widget _buildStatColumn({required String count, required String label}) {
    return Column(
      children: [
        Text(
          count,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white, // เปลี่ยนเป็นสีขาวสำหรับ Dark Mode
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.white70, // สีเทาอ่อนสำหรับข้อความรอง
          ),
        ),
      ],
    );
  }
  // Widget ย่อยสำหรับแสดงรูปภาพ (Grid Item)
  Widget _buildPostGrid(String imageUrl) {
    return Image.network(
      imageUrl,
      fit: BoxFit.cover,
      // เพิ่ม Loading Indicator ขณะโหลดรูปภาพ
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return const Center(child: CircularProgressIndicator(color: Colors.white)); // ปรับสีให้เข้ากับธีม
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    // ต้องใช้ DefaultTabController เนื่องจากมี TabBar
    return DefaultTabController(
      length: 2, // จำนวน Tabs (โพสต์ และ ถูกใจ)
      child: Scaffold(
        backgroundColor: Colors.black, // *** เปลี่ยนพื้นหลังเป็นสีดำ ***
        appBar: AppBar(
          backgroundColor: Colors.black, // *** เปลี่ยน AppBar เป็นสีดำ ***
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.white), // เปลี่ยนไอคอนกลับเป็นสีขาว
            onPressed: () => Navigator.pop(context), // ปุ่มกลับไปหน้า ProfilePage
          ),
          actions: const [
            Padding(
              padding: EdgeInsets.only(right: 16.0),
              child: Icon(Icons.share_outlined, color: Colors.white, size: 24), // เปลี่ยนไอคอนแชร์เป็นสีขาว
            ),
          ],
        ),
        body: Column(
          children: [
            // --- ส่วน Header (รูปโปรไฟล์, สถิติ, ปุ่ม) ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // รูปโปรไฟล์
                      const CircleAvatar(
                        radius: 35,
                        // รูปจาก URL เดียวกัน
                        backgroundImage: NetworkImage(
                            'https://e-sis.e-tech.ac.th/etech/Moduls/studentPhotos/photo/2567/6721611169803.jpg'),
                      ),
                      const SizedBox(width: 10),
                      // ข้อมูลสถิติ
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 10.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildStatColumn(count: '200', label: 'กำลังติดตาม'),
                              _buildStatColumn(count: '308.6 K', label: 'ผู้ติดตาม'),
                              _buildStatColumn(count: '200.4 K', label: 'ถูกใจและบันทึก'),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // ชื่อผู้ใช้และ @handle
                  Row(
                    children: [
                      const Text(
                        'Phailin_Thintabsarn',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white, // เปลี่ยนเป็นสีขาว
                        ),
                      ),
                      const SizedBox(width: 4),
                      // Icon เครื่องหมายถูกสีฟ้า
                      Icon(
                        Icons.check_circle,
                        color: Colors.blue[400], // ปรับเฉดสีเล็กน้อยให้ดูดีขึ้นบนพื้นดำ
                        size: 18,
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    '♪ Phailin14 ▾',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white70, // เปลี่ยนเป็นสีเทาอ่อน
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ปุ่ม "ติดตาม"
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('เริ่มติดตาม...')),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF836FFF), // สีม่วง/น้ำเงิน
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.0),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'ติดตาม',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),

            // --- ส่วน Tab Bar (Grid/Liked) ---
            const TabBar(
              labelColor: Colors.white, // เปลี่ยนสีไอคอน Tab ที่ถูกเลือกเป็นสีขาว
              unselectedLabelColor: Colors.grey, // สีไอคอน Tab ที่ยังไม่ได้เลือก
              indicatorColor: Colors.white, // เปลี่ยนสีเส้นใต้ Tab เป็นสีขาว
              tabs: [
                Tab(icon: Icon(Icons.grid_on_outlined, color: Colors.white)), // Tab 1: โพสต์
                Tab(icon: Icon(Icons.favorite_border, color: Colors.grey)),   // Tab 2: ถูกใจ
              ],
            ),

            // --- ส่วน Grid View (เนื้อหาตาม Tab) ---
            Expanded(
              child: TabBarView(
                children: [
                  // Tab 1: Grid Posts (รูปภาพ)
                  GridView.count(
                    crossAxisCount: 3, // 3 คอลัมน์
                    crossAxisSpacing: 1.0,
                    mainAxisSpacing: 1.0,
                    children: [
                      _buildPostGrid('https://cdn.pixabay.com/photo/2017/11/09/21/41/cat-2934720_1280.jpg'),
                      _buildPostGrid('https://cdn.pixabay.com/photo/2017/07/25/01/22/cat-2536662_1280.jpg'),
                      _buildPostGrid('https://cdn.pixabay.com/photo/2017/02/20/18/03/cat-2083492_1280.jpg'),
                      _buildPostGrid('https://cdn.pixabay.com/photo/2014/11/30/14/11/cat-551554_1280.jpg'),
                    ],
                  ),
                  // Tab 2: Liked Videos (Placeholder)
                  const Center(
                    child: Text('วิดีโอที่ถูกใจจะแสดงที่นี่', style: TextStyle(color: Colors.white54)), // เปลี่ยนเป็นสีขาวเทา
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}