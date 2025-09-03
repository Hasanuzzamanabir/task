// main.dart ফাইল থেকে আপনি এই Home() উইজেটটি কল করবেন

import 'package:calmira_health/views/auth/upload_chat.dart'; // আপনার upload_chat.dart ফাইল
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Upload(),

      // BottomNavigationBar শুধু Home পেজেই থাকবে
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFFC9E9EE),
        currentIndex: 0, // Home পেজে এটা সবসময় 'Upload' সিলেক্টেড থাকবে
        onTap: (index) {
          if (index == 1) {

            Get.to(() => Chat());
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/svg/upload.svg'),
            label: 'Upload',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/svg/aichat.svg'),
            label: 'AI Chat',
          ),
        ],
      ),
    );
  }
}