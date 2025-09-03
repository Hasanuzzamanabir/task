import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';


import '../../controllers/auth/home_controller.dart';
import '../../models/chat_model.dart';

// ===== Upload উইজেট (Scaffold ছাড়া) =====
class Upload extends StatelessWidget {
  const Upload({super.key});

  @override
  Widget build(BuildContext context) {

    final HomeController controller = Get.put(HomeController());

    return Container(
      width: double.infinity,
      height: double.infinity,
      color:  const Color(0xFFE5F6FF),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    const SizedBox(height: 53),
                    Image.asset(
                      'assets/icons/L.png',
                      height: 31,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(width: 92),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Good Morning',
                            style: TextStyle(
                              color: Color(0xFF003049),
                              fontWeight: FontWeight.w600,
                              fontSize: 10,
                            ),
                          ),
                          Text(
                            'Nicolas Smith',
                            style: TextStyle(
                              color: Color(0xFF003049),
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.notifications_none_outlined, color: Color(0xFF003049), size: 28),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.menu, color: Color(0xFF003049), size: 28),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 57),
                    const Text(
                      'Upload Files',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      width: 362,
                      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDFF1FF),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 25,
                            backgroundColor: const Color(0xFFAEDBFF),
                            child: Image.asset('assets/icons/Frame.png'),
                          ),
                          const Text('Upload files', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF003049))),
                          const SizedBox(height: 15),
                          const Text('Click to browse files', style: TextStyle(fontSize: 14, color: Color(0xFF7D7D7D))),
                          const SizedBox(height: 20),
                          SizedBox(
                            width: 209,
                            height: 39,
                            child: ElevatedButton(
                              onPressed: controller.selectAndUploadFiles,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFAEDBFF),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                              child: const Text(
                                'Upload',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF003049),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                        ],
                      ),
                    ),
                    const SizedBox(height: 60),
                    Obx(() {

                      if (controller.uploadedFiles.isEmpty) {
                        return const Center(
                          child: Text(
                            'No files uploaded yet',
                            style: TextStyle(fontSize: 16, color: Color(0xFF7D7D7D)),
                          ),
                        );
                      }

                      else {
                        return ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: controller.uploadedFiles.length,
                          itemBuilder: (context, index) {
                            final file = controller.uploadedFiles[index];
                            return UploadedFileTile(file: file);
                          },
                        );
                      }
                    }),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class UploadedFileTile extends StatelessWidget {
  final UploadedFile file;
  const UploadedFileTile({super.key, required this.file});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return ListTile(
        leading: const Icon(Icons.insert_drive_file, color: Colors.blue),
        title: Text(file.name),
        subtitle: file.isUploading.value
            ? const Text("Uploading...", style: TextStyle(color: Colors.orange))
            : file.wasSuccessful.value == true
            ? const Text("Upload successful", style: TextStyle(color: Colors.green))
            : const Text("Upload failed", style: TextStyle(color: Colors.red)),
        trailing: file.isUploading.value
            ? const SizedBox(
          height: 20,
          width: 20,
          child: CircularProgressIndicator(strokeWidth: 2),
        )
            : Icon(
          file.wasSuccessful.value == true ? Icons.check_circle : Icons.error,
          color: file.wasSuccessful.value == true ? Colors.green : Colors.red,
        ),
      );
    });
  }
}
//chat system
class Chat extends StatelessWidget {
  const Chat({super.key});

  @override
  Widget build(BuildContext context) {

    final HomeController homeController = Get.find<HomeController>();

    return Scaffold(
      backgroundColor: const Color(0xFFE0F7FA),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.blue,
              child: SvgPicture.asset('assets/svg/aichat.svg'),
            ),
            const SizedBox(width: 8),
            const Text(
              'Medicare Bot',
              style: TextStyle(color: Colors.black, fontSize: 24),
            ),
          ],
        ),
        backgroundColor: const Color(0xFFAEDBFF),
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (homeController.chatController.messages.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Text(
                      "Hello! I'm Your AI Assistant. You Can Ask Me Questions About Your Uploaded Files.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
                    ),
                  ),
                );
              }
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: homeController.chatController.messages.length,
                itemBuilder: (context, index) {
                  final message = homeController.chatController.messages[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: MessageBubble(message: message),
                  );
                },
              );
            }),
          ),
          Obx(() {
            if (homeController.chatController.isTyping.value) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Bot is typing...", style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey)),
                ),
              );
            }
            return const SizedBox.shrink();
          }),
          Container(
            height: 79,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFCEE9FF),
              border: Border(top: BorderSide(color: Colors.grey[300]!)),
            ),
            child: Row(
              children: [
                const Icon(Icons.mic, color: Color(0xFF8D6E63)),
                const SizedBox(width: 8),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.blue[100],
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: TextField(
                      controller: homeController.chatController.textController,
                      decoration: InputDecoration(
                        hintText: 'Type Your Message',
                        border: InputBorder.none,
                        hintStyle: TextStyle(color: Colors.grey[600]),
                      ),
                      onSubmitted: (_) => homeController.chatController.sendMessage(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.blue),
                  onPressed: homeController.chatController.sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// --- MessageBubble ক্লাসটিকে Chat ক্লাসের বাইরে আনা হয়েছে ---
class MessageBubble extends StatelessWidget {
  final ChatModel message;
  const MessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    if (message.isSentByUser) {
      return Align(
        alignment: Alignment.centerRight,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              constraints: const BoxConstraints(maxWidth: 250),
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Text(message.text, style: const TextStyle(color: Colors.black)),
            ),
          ],
        ),
      );
    } else {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: Colors.blue,
            child: SvgPicture.asset('assets/svg/aichat.svg'),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                constraints: const BoxConstraints(maxWidth: 250),
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  color: Color(0xFF37474F),
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(20),
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                ),
                child: Text(message.text, style: const TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ],
      );
    }
  }
}