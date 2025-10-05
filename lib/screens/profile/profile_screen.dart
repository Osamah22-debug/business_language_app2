import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        title: const Text(
          "Dashboard",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ✅ صورة واسم وبريد
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 45,
                      backgroundImage: AssetImage("assets/images/logo2.jpg"),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "osama alhomaidi",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const Text(
                      "alanode@hotmail.com",
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    Chip(
                      label: const Text("نشط"),
                      backgroundColor: Colors.green.shade100,
                      labelStyle:
                          const TextStyle(color: Colors.green, fontSize: 14),
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: 0.65,
                      color: Colors.blue,
                      backgroundColor: Colors.grey.shade300,
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      child: const Text("تعديل الملف الشخصي"),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ✅ المعلومات الشخصية
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              color: Colors.blue,
              child: const Text(
                "المعلومات الشخصية",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
            const Card(
              child: Column(
                children: [
                  _ProfileRow(title: "رقم الهوية", value: "222233222"),
                  _ProfileRow(
                      title: "الاسم الكامل",
                      value: "osama ali radman alhomaidi"),
                  _ProfileRow(title: "تاريخ الميلاد", value: "2002-02-20"),
                  _ProfileRow(title: "الجنس", value: "ذكر"),
                  _ProfileRow(title: "الجنسية", value: "يمني"),
                  _ProfileRow(title: "التواصل الشخصي", value: "مباشر"),
                  _ProfileRow(title: "رقم الجوال", value: "+966570037804"),
                  _ProfileRow(title: "عنوان", value: "غير محدد"),
                  _ProfileRow(title: "جهة العمل الحالي", value: "غير محدد"),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ✅ الكورسات النشطة
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              color: Colors.blue,
              child: const Text(
                "كورسات نشطة",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
            const SizedBox(height: 10),
            const _CourseCard(
              title: "اللغة الانجليزية المستوى المتوسط",
              description: "تابع الدراسة",
              image: "assets/images/logo2.jpg",
            ),
            const _CourseCard(
              title: "علوم الحاسب",
              description: "مقدمة في البرمجة",
              image: "assets/images/logo2.jpg",
            ),
          ],
        ),
      ),
    );
  }
}

// 🔹 صف لمعلومة شخصية
class _ProfileRow extends StatelessWidget {
  final String title;
  final String value;

  const _ProfileRow({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title, style: const TextStyle(color: Colors.black54)),
      trailing: Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}

// 🔹 كرت للكورسات
class _CourseCard extends StatelessWidget {
  final String title;
  final String description;
  final String image;

  const _CourseCard(
      {required this.title, required this.description, required this.image});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Image.asset(image, width: 60, height: 60, fit: BoxFit.cover),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(description, style: const TextStyle(color: Colors.grey)),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8))),
              child: const Text("ابدأ الدورة"),
            )
          ],
        ),
      ),
    );
  }
}
