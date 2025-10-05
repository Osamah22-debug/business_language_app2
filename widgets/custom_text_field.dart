import 'package:flutter/material.dart';

// Widget مخصص لحقل إدخال نص
class CustomTextField extends StatelessWidget {
  final TextEditingController controller; // للتحكم بالنص
  final String hintText; // النص التوضيحي
  final IconData icon; // الأيقونة
  final bool obscure; // هل الحقل مخفي (لكلمة المرور)
  final String? Function(String?)? validator; // التحقق من صحة البيانات

  const CustomTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.icon,
    this.obscure = false,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscure, // إخفاء النص لو كان كلمة مرور
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      validator: validator, // استدعاء الدالة للتحقق
    );
  }
}
