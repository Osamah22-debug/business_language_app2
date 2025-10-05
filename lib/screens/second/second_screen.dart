import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../core/routes.dart'; // ✅ استدعاء المسارات

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  // 🔹 كارت الداشبورد
  Widget _buildDashboardCard({
    required Color color,
    required IconData icon,
    required String number,
    required String title,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 5,
      shadowColor: color.withValues(alpha: 0.3), // ✅ بديل withOpacity
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Container(
              width: 6,
              height: 60,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            const SizedBox(width: 18),
            Icon(icon, color: color, size: 42),
            const SizedBox(width: 18),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  number,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  title,
                  style: const TextStyle(fontSize: 16, color: Colors.black54),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  // 🔹 أيقونة مع عدّاد
  Widget _buildIconWithBadge({
    required IconData icon,
    required int count,
    required Color color,
  }) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        CircleAvatar(
          radius: 22,
          backgroundColor: color.withValues(alpha: 0.1),
          child: Icon(icon, color: color, size: 26),
        ),
        if (count > 0)
          Positioned(
            right: -2,
            top: -2,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              child: Text(
                "$count",
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
      ],
    );
  }

  // 🔹 عنصر داخل القائمة الجانبية
  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    Color? color,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: color ?? Colors.black),
      title: Text(title, style: const TextStyle(color: Colors.black)),
      onTap: onTap,
    );
  }

  // 🔹 Dialog تأكيد تسجيل الخروج
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Column(
          children: [
            Icon(Icons.logout, color: Colors.red, size: 50),
            SizedBox(height: 12),
            Text(
              "تسجيل الخروج",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        content: const Text(
          "هل أنت متأكد أنك تريد تسجيل الخروج من الحساب؟",
          style: TextStyle(fontSize: 16),
          textAlign: TextAlign.center,
        ),
        actionsAlignment: MainAxisAlignment.spaceBetween,
        actionsPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () => Navigator.pop(context),
            child: const Text("إلغاء"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              Navigator.pop(context); // يغلق الـ Dialog
              Navigator.of(context).pop(); // يغلق الـ Drawer
              Navigator.pushNamedAndRemoveUntil(
                context,
                Routes.login,
                (route) => false,
              );
            },
            child: const Text("نعم، تسجيل الخروج"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),

      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 2,
        title: const Text(
          "Dashboard",
          style: TextStyle(
            color: Colors.black, fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
        actions: [
          _buildIconWithBadge(
            icon: Icons.chat_bubble_outline, count: 3, color: Colors.blue),
          const SizedBox(width: 12),
          _buildIconWithBadge(
            icon: Icons.notifications_none, count: 5, color: Colors.orange),
          const SizedBox(width: 12),
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.account_circle, color: Colors.black),
              onPressed: () => Scaffold.of(context).openEndDrawer(),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),

      // ✅ Drawer جانبي
      endDrawer: Drawer(
        backgroundColor: Colors.white,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.white),
              child: Row(
                children: [
                  Icon(Icons.school, color: Colors.black, size: 28),
                  SizedBox(width: 10),
                  Text(
                    "حسابي",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Spacer(),
                  Icon(Icons.arrow_drop_down, color: Colors.black),
                ],
              ),
            ),
            _buildDrawerItem(
              icon: Icons.dashboard,
              title: "لوحة التحكم",
              color: Colors.green,
            ),
            _buildDrawerItem(
              icon: Icons.person,
              title: "ملفي الشخصي",
              color: Colors.orange,
              onTap: () {
                Navigator.of(context).pop(); // يغلق Drawer
                Navigator.pushNamed(context, Routes.loading);
                Future.delayed(const Duration(seconds: 2), () {
                  // ignore: use_build_context_synchronously
                  Navigator.pushReplacementNamed(context, Routes.profile);
                });
              },
            ),
            _buildDrawerItem(
              icon: Icons.play_circle,
              title: "كورساتي",
              color: Colors.blue,
            ),
            _buildDrawerItem(
              icon: Icons.menu_book,
              title: "الدورات المتاحة",
              color: Colors.orange,
              onTap: () {
                Navigator.of(context).pop(); // يغلق Drawer
                Navigator.pushNamed(context, Routes.loading);
                Future.delayed(const Duration(seconds: 2), () {
                  Navigator.pushReplacementNamed(
                      // ignore: use_build_context_synchronously
                      context, Routes.availableCourses);
                });
              },
            ),
            _buildDrawerItem(
              icon: Icons.calendar_month,
              title: "التقويم",
              color: Colors.teal,
            ),
            _buildDrawerItem(
              icon: Icons.emoji_events,
              title: "قائمة الشرف",
              color: Colors.yellow,
            ),
            _buildDrawerItem(
              icon: Icons.headset_mic,
              title: "الدعم",
              color: Colors.blueAccent,
            ),
            _buildDrawerItem(
              icon: Icons.notifications,
              title: "الإشعارات",
              color: Colors.red,
            ),
            const Divider(color: Colors.grey),
            _buildDrawerItem(
              icon: FontAwesomeIcons.whatsapp,
              title: "تحدث عبر واتساب",
              color: Colors.green,
            ),
            _buildDrawerItem(
              icon: Icons.exit_to_app,
              title: "تسجيل الخروج",
              color: Colors.red,
              onTap: () => _showLogoutDialog(context),
            ),
          ],
        ),
      ),

      // ✅ الجسم
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  )
                ],
              ),
              child: const TextField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "ابحث هنا...",
                  icon: Icon(Icons.search, color: Colors.grey),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "لوحة تحكم الطالب",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            _buildDashboardCard(
              color: Colors.blue,
              icon: Icons.school,
              number: "2",
              title: "الدورات النشطة",
            ),
            _buildDashboardCard(
              color: Colors.green,
              icon: Icons.check_circle,
              number: "1",
              title: "الدورات المكتملة",
            ),
            _buildDashboardCard(
              color: Colors.orange,
              icon: Icons.card_membership,
              number: "-",
              title: "الشهادات",
            ),
            _buildDashboardCard(
              color: Colors.red,
              icon: Icons.menu_book,
              number: "5",
              title: "إجمالي الدورات",
            ),

            const SizedBox(height: 30),

            const Text(
              "📚 جميع الدورات المتاحة",
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
