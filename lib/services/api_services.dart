import 'dart:convert';
import 'package:calmira_health/models/upload_response_model.dart';
import 'package:get/get.dart'; // GetX ইম্পোর্ট করুন
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/login_response_model.dart';

class ApiService extends GetxService {
  // GetxService এক্সটেন্ড করুন

  final String baseUrl = "https://a3a5916d4e6f.ngrok-free.app/";

  Future<void> _saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
  }

//log in
  Future<LoginResponseModel?> login(String email, String password) async {
    final url = Uri.parse('$baseUrl/api/v1/auth/login/');
    print("Attempting to login...");
    print("URL: $url");
    print(
      "Request Body: ${jsonEncode({'email': email, 'password': password})}",
    );
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode({'email': email, 'password': password}),
      );
      print("Response Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");
      if (response.statusCode == 200) {
        print(response);
        final loginData = LoginResponseModel.fromJson(
          jsonDecode(response.body),
        );
        await _saveToken(loginData.accessToken);
        return loginData;
      }
    } catch (e) {
      print("Login Error: $e");
    }
    return null;
  }
  //file upload
Future<UploadResponseModel?>uploadFile(String filePath)async{
    final token = await getToken();
    if(token == null){
      print("Authentication token not found for upload.");
      return null;
    }
    final url = Uri.parse('$baseUrl/api/v1/chatbot/upload/');
    try{
      var request = http.MultipartRequest('Post',url);
      request.headers['Authorization']='Bearer $token';
      request.files.add(await http.MultipartFile.fromPath('files', filePath));
      var streamedResponse = await request.send();
     // final response = await http.Response.fromStream(streamedResponse);
final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200 || response.statusCode == 201) {

        if (response.body.isEmpty) {
          return UploadResponseModel(message: "File uploaded successfully!");
        }

        return UploadResponseModel.fromJson(jsonDecode(response.body));
      } else {

        return null;
      }
    } catch (e) {
      print("An EXCEPTION occurred during file upload: $e");
      return null;

    }


}
  Future<String?> sendMessage(String question) async {
    // বিদ্যমান getToken() মেথড ব্যবহার করে টোকেন নিন
    final token = await getToken();
    if (token == null) {
      print("Authentication token not found for sending message.");
      return null; // টোকেন না থাকলে মেসেজ পাঠানো সম্ভব নয়
    }

    final url = Uri.parse('$baseUrl/api/v1/chatbot/chat/');

    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };

    final body = jsonEncode({'question': question});

    try {
      final response = await http.post(url, headers: headers, body: body);

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        // API থেকে আসা 'answer' রিটার্ন করুন
        return responseData['answer'] as String?;
      } else {
        // কোনো এরর হলে কনসোলে প্রিন্ট করুন এবং null রিটার্ন করুন
        print("Failed to send message. Status: ${response.statusCode}, Body: ${response.body}");
        return null;
      }
    } catch (e) {
      print("An EXCEPTION occurred while sending message: $e");
      return null;
    }}
}
