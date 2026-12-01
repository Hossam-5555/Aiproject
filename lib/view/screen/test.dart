import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animate_do/animate_do.dart'; // استدعاء المكتبة

class AuthPage extends StatelessWidget {
  const AuthPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigoAccent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: FadeIn(
          delay: const Duration(milliseconds: 800), // زرار الرجوع يظهر في الآخر خالص بهدوء
          child: IconButton(
            icon: const Icon(Icons.close, color: Colors.white, size: 30),
            onPressed: () => Get.back(),
          ),
        ),
      ),
      body: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 50),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            boxShadow: const [
              BoxShadow(color: Colors.black26, blurRadius: 15, offset: Offset(0, 8)),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // العنصر الأول: الأيقونة (تظهر فوراً بتأثير الـ Zoom)
              ZoomIn(
                duration: const Duration(milliseconds: 500),
                child: const Icon(
                  Icons.lock_person_rounded,
                  size: 80,
                  color: Colors.indigoAccent,
                ),
              ),
              const SizedBox(height: 20),
              
              // العنصر التاني: العنوان (يظهر بعد 200 ملي ثانية من تحت لفوق)
              FadeInUp(
                delay: const Duration(milliseconds: 200),
                duration: const Duration(milliseconds: 500),
                child: const Text(
                  'تسجيل الدخول',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              
              // العنصر التالت: النص الفرعي (يظهر بعد 400 ملي ثانية)
              FadeInUp(
                delay: const Duration(milliseconds: 400),
                duration: const Duration(milliseconds: 500),
                child: const Text(
                  'هذه صفحة تجريبية (رسم فقط)',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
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