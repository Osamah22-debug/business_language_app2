import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class AvailableCoursesScreen extends StatefulWidget {
  const AvailableCoursesScreen({super.key});

  @override
  State<AvailableCoursesScreen> createState() => _AvailableCoursesScreenState();
}

class _AvailableCoursesScreenState extends State<AvailableCoursesScreen> {
  int _selectedCategory = 0;
  int _currentPage = 0;

  final CarouselSliderController _controller = CarouselSliderController(); // ✅

  final List<Map<String, dynamic>> categories = [
    {
      "title": "الاستعداد الوظيفي",
      "courses": [
        {
          "image": "assets/images/logo3.png",
          "name": "أساسيات المحاسبة",
          "level": "مبتدئ",
          "duration": "10 ساعات",
          "price": "1,000 ريال"
        },
        {
          "image": "assets/images/logo3.png",
          "name": "التفكير النقدي",
          "level": "متوسط",
          "duration": "12 ساعة",
          "price": "1,200 ريال"
        },
        {
          "image": "assets/images/logo3.png",
          "name": "مهارات السيرة والمقابلة",
          "level": "متوسط",
          "duration": "8 ساعات",
          "price": "900 ريال"
        },
      ]
    },
    {
      "title": "التكنولوجيا",
      "courses": [
        {
          "image": "assets/images/logo3.png",
          "name": "مقدمة في الذكاء الاصطناعي",
          "level": "متقدم",
          "duration": "20 ساعة",
          "price": "2,000 ريال"
        },
        {
          "image": "assets/images/logo3.png",
          "name": "برمجة تطبيقات Flutter",
          "level": "متوسط",
          "duration": "15 ساعة",
          "price": "1,500 ريال"
        },
        {
          "image": "assets/images/logo3.png",
          "name": "أساسيات تطوير الويب",
          "level": "مبتدئ",
          "duration": "18 ساعة",
          "price": "1,200 ريال"
        },
      ]
    },
    {
      "title": "الأعمال والريادة",
      "courses": [
        {
          "image": "assets/images/logo3.png",
          "name": "إدارة المشاريع",
          "level": "متوسط",
          "duration": "14 ساعة",
          "price": "1,400 ريال"
        },
        {
          "image": "assets/images/logo3.png",
          "name": "مبادئ التسويق",
          "level": "مبتدئ",
          "duration": "10 ساعات",
          "price": "1,000 ريال"
        },
      ]
    },
  ];

  @override
  Widget build(BuildContext context) {
    final currentCourses = categories[_selectedCategory]["courses"] as List;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
        title: const Text(
          "جميع الدورات المتاحة",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),

          // 🔹 التصنيفات
          Center(
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 10,
              runSpacing: 10,
              children: List.generate(categories.length, (index) {
                final isSelected = index == _selectedCategory;
                return GestureDetector(
                  onTap: () => setState(() {
                    _selectedCategory = index;
                    _currentPage = 0; // نرجع للسلايد الأول
                  }),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Colors.blue
                          : Colors.grey.withValues(alpha: 0.15),
                      border: Border.all(
                        color: isSelected ? Colors.blue : Colors.grey.shade300,
                      ),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Text(
                      categories[index]["title"] as String,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isSelected ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),

          const SizedBox(height: 18),

          // 🔹 العنوان
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Center(
              child: Text(
                categories[_selectedCategory]["title"] as String,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),

          const SizedBox(height: 10),

          // 🔹 السلايدر
          Expanded(
            child: Stack(
              alignment: Alignment.center,
              children: [
                CarouselSlider.builder(
                  carouselController: _controller,
                  itemCount: currentCourses.length,
                  itemBuilder: (context, index, realIndex) {
                    final course = currentCourses[index] as Map<String, dynamic>;
                    return _buildCourseCard(course);
                  },
                  options: CarouselOptions(
                    height: 420,
                    enlargeCenterPage: true,
                    enableInfiniteScroll: false,
                    viewportFraction: 0.72,
                    onPageChanged: (index, reason) {
                      setState(() => _currentPage = index);
                    },
                  ),
                ),

                // ◀️ يسار
                Positioned(
                  left: 10,
                  child: CircleAvatar(
                    backgroundColor: Colors.black.withValues(alpha: 0.3),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                      onPressed: () {
                        if (_currentPage > 0) {
                          _controller.animateToPage(
                            _currentPage - 1,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.ease,
                          );
                        }
                      },
                    ),
                  ),
                ),

                // ▶️ يمين
                Positioned(
                  right: 10,
                  child: CircleAvatar(
                    backgroundColor: Colors.black.withValues(alpha: 0.3),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_forward_ios, color: Colors.white),
                      onPressed: () {
                        if (_currentPage < currentCourses.length - 1) {
                          _controller.animateToPage(
                            _currentPage + 1,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.ease,
                          );
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 كارت الدورة
  Widget _buildCourseCard(Map<String, dynamic> course) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 5,
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.asset(
              course["image"] as String,
              height: 170,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Text(
                  course["name"] as String,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                ),
                const SizedBox(height: 8),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.play_circle_outline, size: 18, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(course["duration"] as String,
                        style: const TextStyle(color: Colors.grey)),
                    const SizedBox(width: 12),
                    const Icon(Icons.school, size: 18, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(course["level"] as String,
                        style: const TextStyle(color: Colors.grey)),
                  ],
                ),

                const SizedBox(height: 8),
                Text(
                  course["price"] as String,
                  style: const TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    onPressed: () {
                      // TODO: الانتقال لصفحة تفاصيل الدورة
                    },
                    icon: const Icon(Icons.shopping_cart),
                    label: const Text("التسجيل الآن"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
