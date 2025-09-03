// lib/controllers/chat_controller.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../models/chat_model.dart';
import '../../services/api_services.dart';


class ChatController extends GetxController {


  final ApiService _apiService = Get.find<ApiService>();

  // --- State Variables ---
  var isTyping = false.obs;
  var messages = <ChatModel>[].obs;
  final textController = TextEditingController();


  void sendMessage() async {
    final userMessageText = textController.text.trim();
    if (userMessageText.isEmpty) return;


    messages.add(ChatModel(text: userMessageText, isSentByUser: true));
    textController.clear();
    isTyping.value = true;

    try {
      // 1. সঠিক পদ্ধতিতে ApiService-এর মেথড কল করুন
      // 2. টোকেন পাঠানোর দরকার নেই, সার্ভিস নিজে থেকেই ম্যানেজ করবে
      final String? botResponseText = await _apiService.sendMessage(userMessageText);

      // 3. null রেসপন্স চেক করুন
      if (botResponseText != null) {
        messages.add(ChatModel(text: botResponseText, isSentByUser: false));
      } else {
        // null আসলে একটি এরর মেসেজ দেখান
        messages.add(ChatModel(text: "Sorry, I couldn't get a response.", isSentByUser: false));
      }

    } catch (e) {
      messages.add(ChatModel(text: "An error occurred. Please try again.", isSentByUser: false));
      print("ChatController Error: $e");
    } finally {
      isTyping.value = false;
    }
  }
}